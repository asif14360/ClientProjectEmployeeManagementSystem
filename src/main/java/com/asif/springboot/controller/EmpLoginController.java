package com.asif.springboot.controller;

import java.time.Duration;
import java.time.LocalDateTime;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.asif.springboot.model.Employee;
import com.asif.springboot.service.EmailServices;
import com.asif.springboot.service.EmployeeService;

import jakarta.servlet.http.HttpSession;

@Controller
public class EmpLoginController {

    @Autowired
    private EmailServices emailServices;

    @Autowired
    private EmployeeService employeeService;

    private static final int MAX_ATTEMPTS = 5;
    private static final int LOCK_MINUTES = 5;

    @GetMapping("/employeeLogin")
    public String empLoginPage(Model model, HttpSession session) {
        checkLockStatus(model, session);
        return "employeeLogin";
    }

    @PostMapping("/login")
    public String empLogin(Model model,
                           @RequestParam String empId,
                           @RequestParam String email,
                           HttpSession session) {

        if (isLocked(session)) {
            checkLockStatus(model, session);
            return "employeeLogin";
        }

        Employee emp = employeeService.findEmployeeById(empId);

        if (emp == null) {
            model.addAttribute("error", "Employee " + empId + " does not exist.");
            return "employeeLogin";
        }

        if (!emp.getEmployeeEmail().equalsIgnoreCase(email)) {
            model.addAttribute("error", "Your Email Id is wrong");
            return "employeeLogin";
        }

     
        session.removeAttribute("empAttempts");
        session.removeAttribute("empLockTime");

        
        String sentOtp = emailServices.sendOtpEmail(email);

       
        session.setAttribute("otp", sentOtp);
        session.setAttribute("employeeTemp", emp);
        session.setAttribute("email", email);

        model.addAttribute("showOtp", true);
        model.addAttribute("successMsg", "Please enter OTP sent to " + email);
        return "employeeLogin";
    }

    @PostMapping("/validateOtp")
    public String validateOtp(@RequestParam String otp,
                              Model model,
                              HttpSession session) {

        if (isLocked(session)) {
            checkLockStatus(model, session);
            return "employeeLogin";
        }

        String sentOtp = (String) session.getAttribute("otp");
        Employee emp = (Employee) session.getAttribute("employeeTemp");

        if (sentOtp != null && sentOtp.equals(otp)) {
          
            session.removeAttribute("empAttempts");
            session.removeAttribute("empLockTime");

            session.setAttribute("employee", emp);

            return "employeeDashboard";
        } else {
            // ❌ Wrong OTP
            Integer attempts = (Integer) session.getAttribute("empAttempts");
            attempts = (attempts == null) ? 1 : attempts + 1;
            session.setAttribute("empAttempts", attempts);

            if (attempts >= MAX_ATTEMPTS) {
                session.setAttribute("empLockTime", LocalDateTime.now());
                checkLockStatus(model, session);
                return "employeeLogin";
            }

            int remaining = MAX_ATTEMPTS - attempts;
            model.addAttribute("error", "Incorrect OTP. Attempts left: " + remaining);
            model.addAttribute("showOtp", true);
            model.addAttribute("empId", emp != null ? emp.getEmployeeId() : "");
            model.addAttribute("email", session.getAttribute("email"));

            return "employeeLogin";
        }
    }

    private boolean isLocked(HttpSession session) {
        LocalDateTime lockTime = (LocalDateTime) session.getAttribute("empLockTime");
        if (lockTime == null) return false;

        LocalDateTime now = LocalDateTime.now();
        return Duration.between(lockTime, now).toMinutes() < LOCK_MINUTES;
    }

    private void checkLockStatus(Model model, HttpSession session) {
        LocalDateTime lockTime = (LocalDateTime) session.getAttribute("empLockTime");
        if (lockTime != null) {
            long elapsed = Duration.between(lockTime, LocalDateTime.now()).toSeconds();
            long remaining = LOCK_MINUTES * 60 - elapsed;
            if (remaining > 0) {
                model.addAttribute("lockout", true);
                model.addAttribute("remainingSeconds", remaining);
            } else {
                session.removeAttribute("empLockTime");
                session.removeAttribute("empAttempts");
            }
        }
    }

    @GetMapping("/employeeDashboard")
    public String showDashboard(HttpSession session) {
        if (session.getAttribute("employee") == null) {
            return "redirect:/employeeLogin";
        }
        return "employeeDashboard";
    }

    
}
