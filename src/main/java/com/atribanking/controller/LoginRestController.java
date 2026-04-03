package com.atribanking.controller;

import java.util.HashMap;
import java.util.Map;

import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import com.atribanking.model.User;
import com.atribanking.repository.UserRepository;
import com.atribanking.util.LoginLockManager;
import com.atribanking.util.PasswordHashUtil;

@RestController
@RequestMapping("/api")
public class LoginRestController {

    @Autowired
    private UserRepository userRepository;

    @PostMapping("/login")
public Map<String, Object> login(
        @RequestBody User user,
        HttpSession session) {

    Map<String, Object> response = new HashMap<>();

        int empid = user.getEmpid();

    if(LoginLockManager.isLocked(empid)){
        response.put("status","locked");
        response.put("lockTime", LoginLockManager.remaining(empid));
        response.put("message","Account locked for 20 sec");
        return response;
    }

    String hashedPassword = PasswordHashUtil.hashPassword(user.getPassword());

    User dbUser = userRepository.findByEmpidAndPassword(
            empid, hashedPassword);

    if (dbUser != null) {

        session.setAttribute("LOGGED_IN_USER", dbUser);
        session.setAttribute("USER_ROLE", dbUser.getRole());

        LoginLockManager.success(empid);

        response.put("status", "success");
        response.put("role", dbUser.getRole());
        response.put("message", "Login successful");

    } else {

        int remaining = LoginLockManager.loginFail(empid);

        response.put("status", "error");
        response.put("remaining", remaining);

    if(remaining > 0){
    response.put("message", "Invalid credentials. Remaining attempts: " + remaining);
    }   else{
    response.put("message", "Invalid credentials. Account locked for 20 seconds.");
    }
    }
    return response;
    }
    }
