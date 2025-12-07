package com.springract.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import com.springract.entity.UserInfo;
import com.springract.service.UserLogingService;

import jakarta.servlet.http.HttpServletRequest;

@Controller
public class UiController {
	
	@Autowired
	public UserLogingService userLogingService;
	
	@GetMapping("/hello")
	public String hello() {
		return "hello_world";
	}
		
	
	@PostMapping("/userlog")
	public String userlog(HttpServletRequest request) {
		String username = request.getParameter("name");
		String email = request.getParameter("email");
		
		String s = userLogingService.saveUserLog(username, email);

		return "redirect:/users";
	}
	@GetMapping("/users")
    public String listUsers(Model model) {
        List<UserInfo> users = userLogingService.getAllUsers();
        model.addAttribute("data", users);
        model.addAttribute("total", users.size());
        return "users"; 
    }
	
	@PostMapping("/user/edit")
	public String updateUser(HttpServletRequest request) {
	    Long id = Long.parseLong(request.getParameter("id"));
	    String name = request.getParameter("name");
	    String email = request.getParameter("email");
	    
	    userLogingService.updateUser(id, name, email);
	    return "redirect:/users";
	}
}