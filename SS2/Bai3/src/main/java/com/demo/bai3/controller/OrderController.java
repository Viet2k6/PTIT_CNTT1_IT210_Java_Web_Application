package com.demo.bai3.controller;

import jakarta.servlet.ServletContext;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import java.util.Arrays;
import java.util.Scanner;

@Controller
public class OrderController {
    @Autowired
    ServletContext app;

    @GetMapping("/orders")
    public String showOrders(HttpSession session, Model model) {
        if (session.getAttribute("user") == null){
            return "redirect:/login";
        }
        model.addAttribute("items", Arrays.asList("Laptop", "Chuột", "Bàn phím"));
        synchronized (app) {
            Integer views = (Integer) app.getAttribute("totalViewCount");
            if (views == null) {
                views = 0;
            }
            app.setAttribute("totalViewCount", views + 1);
        }
        return "orders";
    }
}