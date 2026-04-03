package com.atribanking.aspect;

import com.atribanking.model.User;
import com.atribanking.model.WorkLog;
import com.atribanking.repository.WorkLogRepository;

import javax.servlet.http.HttpSession;
import javax.servlet.http.HttpServletRequest;

import org.aspectj.lang.JoinPoint;
import org.aspectj.lang.annotation.AfterReturning;
import org.aspectj.lang.annotation.Aspect;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import java.util.Date;

@Aspect
@Component
public class WorkLogAspect {

    @Autowired(required = false)
    private HttpSession session;

    @Autowired(required = false)
    private HttpServletRequest request;

    @Autowired
    private WorkLogRepository workLogRepository;

    @AfterReturning("execution(* com.atribanking.controller..*(..))")
    public void logEmployeeWork(JoinPoint joinPoint) {

        try {

            System.out.println("AOP TRIGGERED");

            if (session == null || request == null) return;

            String api = request.getRequestURI();

            if (api.contains("/api/login")) return;

            User user = (User) session.getAttribute("LOGGED_IN_USER");

            if (user == null) return;

            String role = user.getRole();
            if (!"EMPLOYEE".equals(role) && !"ADMIN".equals(role)) {
            return; 
            }
            WorkLog log = new WorkLog();

            log.setEmpid(user.getEmpid());
            log.setRole(user.getRole());
            log.setAction(joinPoint.getSignature().getName());
            log.setApi(api);
            log.setCreatedAt(new Date());

            workLogRepository.saveAndFlush(log);

            System.out.println("WorkLog Saved");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}