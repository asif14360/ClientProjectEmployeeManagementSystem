package com.asif.springboot.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.asif.springboot.service.AdminService;

import jakarta.servlet.http.HttpSession;

@Controller
public class LoginController {
	
	@Autowired
	AdminService adminService;
	@GetMapping("adminLogin")
	public String adminLoginPage()
	{
		return "adminLogin";
	}
	@PostMapping("adminLogin")
	public String showAdminHome(@RequestParam("username") String username, @RequestParam("password") String password,
			Model model, HttpSession httpSession) {
		boolean check = adminService.checkAdmin(username, password);
		if (check) {
			model.addAttribute("pageTitle", "Admin home");
			model.addAttribute("contentPage", "welcome.jsp");
			httpSession.setAttribute("user", username);
			return "adminDashboard";
		} else
			model.addAttribute("error", "Invalid username/password");
		return "adminLogin";
	}

	@GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "home";
    }
	@GetMapping("home")
	public String homePage()
	{
		return "home";
	}
}
