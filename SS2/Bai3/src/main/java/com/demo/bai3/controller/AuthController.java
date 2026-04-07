package com.demo.bai3.controller;

import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.Scanner;
@Controller
public class AuthController {
    @GetMapping("/login")
    public String login(@RequestParam(value = "user", required = false) String user,
                        @RequestParam(value = "pass", required = false) String pass,
                        HttpSession session,
                        Model model) {

        if (user == null || pass == null){
            return "login";
        }
        if ("admin".equals(user) && "admin123".equals(pass)) {
            session.setAttribute("user", user);
            session.setAttribute("role", "Admin");
            return "redirect:/orders";
        }
        model.addAttribute("error", "Sai tài khoản hoặc mật khẩu");
        return "login";
    }

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login";
    }
}
