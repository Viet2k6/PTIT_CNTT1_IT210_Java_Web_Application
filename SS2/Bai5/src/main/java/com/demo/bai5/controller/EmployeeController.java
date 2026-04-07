package com.demo.bai5.controller;

import com.demo.bai5.model.Employee;
import com.demo.bai5.service.EmployeeService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import java.util.Scanner;

@Controller
@RequestMapping("/employees")
public class EmployeeController {
    @Autowired private EmployeeService service;

    @GetMapping
    public String list(HttpSession session, Model model) {
        if (session.getAttribute("loggedUser") == null) return "redirect:/login";
        model.addAttribute("employees", service.getAll());
        model.addAttribute("totalTech", service.getTechSalary());
        return "employees/list";
    }

    @GetMapping("/detail")
    public String detail(@PathVariable(value = "code") String code, HttpSession session, Model model) {
        if (session.getAttribute("loggedUser") == null) return "redirect:/login";
        Employee e = service.getByCode(code);
        if (e == null) throw new RuntimeException("Không tìm thấy NV: " + code);
        model.addAttribute("e", e);
        return "employees/detail";
    }
}
