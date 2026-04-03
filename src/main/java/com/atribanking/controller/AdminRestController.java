
package com.atribanking.controller;

import java.util.HashMap;
import java.util.Map;
import javax.servlet.http.HttpSession;

import org.springframework.web.bind.annotation.*;

import com.atribanking.model.User;

@RestController
@RequestMapping("/admin")
public class AdminRestController {

    @GetMapping("/adminhome")
    public Map<String, Object> adminhome(HttpSession session) {

        Map<String, Object> response = new HashMap<>();

        User user = (User) session.getAttribute("LOGGED_IN_USER");

        if (user == null) {
            response.put("status", "error");
            response.put("message", "Please login first");
            return response;
        }

        if (!"ADMIN".equals(user.getRole())) {
            response.put("status", "error");
            response.put("message", "Access denied (ADMIN only)");
            return response;
        }

        response.put("status", "success");
        response.put("message", "Welcome Admin");
        response.put("adminName", user.getEmpid());

        return response;
    }
}
