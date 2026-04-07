package com.demo.bai5.service;

import com.demo.bai5.model.Employee;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Scanner;
@Service
public class EmployeeService {
    private List<Employee> list = new ArrayList<>(Arrays.asList(
            new Employee("NV001", "Nguyễn Văn A", "Kế toán", 15000000, "2020-03-01", "Đang làm"),
            new Employee("NV002", "Lê Văn B", "Kinh doanh", 18500000, "2021-11-20", "Nghỉ phép"),
            new Employee("NV003", "Trần Thị C", "Kế toán", 12000000, "2023-06-10", "Thử việc")
    ));

    public List<Employee> getAll() { return list; }
    public Employee getByCode(String code) {
        return list.stream().filter(e -> e.getCode().equals(code)).findFirst().orElse(null);
    }
    public double getTechSalary() {
        return list.stream().filter(e -> "Kỹ thuật".equals(e.getDepartment())).mapToDouble(Employee::getSalary).sum();
    }
}
