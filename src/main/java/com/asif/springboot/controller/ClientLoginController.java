package com.asif.springboot.controller;

import java.time.Duration;
import java.time.LocalDateTime;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.asif.springboot.model.Client;
import com.asif.springboot.model.Employee;
import com.asif.springboot.model.Project;
import com.asif.springboot.service.ClientService;
import com.asif.springboot.service.EmailServices;
import com.asif.springboot.service.EmployeeService;
import com.asif.springboot.service.ProjectService;

import jakarta.servlet.http.HttpSession;

@Controller
public class ClientLoginController {

@Autowired
private ClientService clientService;
@Autowired
private EmployeeService employeeService;
@Autowired
private ProjectService projectService;
@Autowired
private EmailServices emailServices;

private static final int MAX_ATTEMPTS = 5;
private static final int LOCK_MINUTES = 5;

@GetMapping("/clientLogin")
public String clientLoginPage(Model model, HttpSession session) {
    checkLockStatus(model, session);
    return "clientLogin";
}

@PostMapping("/loginClient")
public String clientLogin(Model model,
                          @RequestParam String clientId,
                          @RequestParam String email,
                          HttpSession session) {

    if (isLocked(session)) {
        checkLockStatus(model, session);
        return "clientLogin";
    }

    Client client = clientService.getClientById(clientId);
    if (client == null) {
        model.addAttribute("error", "Client " + clientId + " does not exist");
        return "clientLogin";
    }

    boolean emailMatch = client.getContactPersons()
                               .stream()
                               .anyMatch(cp -> cp.getContactPersonEmail().equalsIgnoreCase(email));

    if (!emailMatch) {
        model.addAttribute("error", "Wrong Email Id");
        return "clientLogin";
    }

    
    session.removeAttribute("attempts");
    session.removeAttribute("lockTime");

    String sentOtp = emailServices.sendOtpEmail(email);
    session.setAttribute("otp", sentOtp);
    session.setAttribute("clientTemp", client);
    session.setAttribute("email", email);

    model.addAttribute("showOtp", true);
    model.addAttribute("successMsg", "Please enter OTP sent to " + email);
    return "clientLogin";
}

@PostMapping("/validateClientOtp")
public String validateClientOtp(@RequestParam String otp, Model model, HttpSession session) {

    if (isLocked(session)) {
        checkLockStatus(model, session);
        return "clientLogin";
    }

    String sentOtp = (String) session.getAttribute("otp");
    Client client = (Client) session.getAttribute("clientTemp");

    if (otp != null && sentOtp != null && otp.equals(sentOtp)) {
     
        session.removeAttribute("attempts");
        session.removeAttribute("lockTime");

        session.setAttribute("client", client);

        List<Project> projects = projectService.getProjectByClientId(client.getClientId());
        List<Employee> employees = employeeService.findByClientId(client.getClientId());

        session.setAttribute("projects", projects);
        session.setAttribute("employees", employees);

        return "clientDashboard";
    } else {
      
        Integer attempts = (Integer) session.getAttribute("attempts");
        attempts = (attempts == null) ? 1 : attempts + 1;
        session.setAttribute("attempts", attempts);

        if (attempts >= MAX_ATTEMPTS) {
            session.setAttribute("lockTime", LocalDateTime.now());
            checkLockStatus(model, session);
            return "clientLogin";
        }

        int remaining = MAX_ATTEMPTS - attempts;
        model.addAttribute("error", "Invalid OTP. Attempts left: " + remaining);
        model.addAttribute("showOtp", true);
        model.addAttribute("clientId", client != null ? client.getClientId() : "");
        model.addAttribute("email", session.getAttribute("email"));

        return "clientLogin";
    }
}

private boolean isLocked(HttpSession session) {
    LocalDateTime lockTime = (LocalDateTime) session.getAttribute("lockTime");
    if (lockTime == null) return false;

    LocalDateTime now = LocalDateTime.now();
    return Duration.between(lockTime, now).toMinutes() < LOCK_MINUTES;
}

private void checkLockStatus(Model model, HttpSession session) {
    LocalDateTime lockTime = (LocalDateTime) session.getAttribute("lockTime");
    if (lockTime != null) {
        long elapsed = Duration.between(lockTime, LocalDateTime.now()).toSeconds();
        long remaining = LOCK_MINUTES * 60 - elapsed;
        if (remaining > 0) {
            model.addAttribute("lockout", true);
            model.addAttribute("remainingSeconds", remaining);
        } else {
            session.removeAttribute("lockTime");
            session.removeAttribute("attempts");
        }
    }
}

@GetMapping("/clientDashboard")
public String clientDashboard(HttpSession session, Model model) {
    Client client = (Client) session.getAttribute("client");
    if (client == null) {
        return "redirect:/clientLogin";
    }

    model.addAttribute("client", client);
    model.addAttribute("projects", session.getAttribute("projects"));
    model.addAttribute("employees", session.getAttribute("employees"));

    return "clientDashboard";
}


}
