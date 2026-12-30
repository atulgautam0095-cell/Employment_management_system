package com.example.ems.controller;

import com.example.ems.model.Employee;
import com.example.ems.service.EmployeeService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.ModelAndView;

import java.util.List;

/**
 * Employee Controller
 * Demonstrates Spring MVC, Controller, RequestMappings (GET/POST), ModelAndView, and Form Handling
 */
@Controller
public class EmployeeController {

    private final EmployeeService employeeService;

    // Autowired constructor dependency injection for Controller
    @Autowired
    public EmployeeController(EmployeeService employeeService) {
        this.employeeService = employeeService;
    }

    // 1. Home Page
    @GetMapping("/")
    public ModelAndView showHomePage() {
        ModelAndView mav = new ModelAndView("index");
        mav.addObject("pageTitle", "Employee Management System - Home");
        return mav;
    }

    // 2. View All Employees
    @GetMapping("/list")
    public ModelAndView listEmployees() {
        ModelAndView mav = new ModelAndView("employee-list");
        List<Employee> list = employeeService.getAllEmployees();
        mav.addObject("employees", list);
        return mav;
    }

    // 3. Show Add Employee Form
    @GetMapping("/add")
    public ModelAndView showAddForm() {
        ModelAndView mav = new ModelAndView("add-employee");
        mav.addObject("employee", new Employee());
        return mav;
    }

    // 4. Save New Employee (POST Mapping with Validation)
    @PostMapping("/save")
    public ModelAndView saveEmployee(@ModelAttribute("employee") Employee employee) {
        // Validation Checks
        if (employee.getName() == null || employee.getName().trim().isEmpty() ||
            employee.getEmail() == null || employee.getEmail().trim().isEmpty() ||
            employee.getDepartment() == null || employee.getDepartment().trim().isEmpty()) {
            
            ModelAndView mav = new ModelAndView("add-employee");
            mav.addObject("errorMessage", "All fields (Name, Email, Department) are required!");
            mav.addObject("employee", employee);
            return mav;
        }

        if (employee.getSalary() <= 0) {
            ModelAndView mav = new ModelAndView("add-employee");
            mav.addObject("errorMessage", "Salary must be greater than 0!");
            mav.addObject("employee", employee);
            return mav;
        }

        employeeService.addEmployee(employee);
        return new ModelAndView("redirect:/list");
    }

    // 5. Show Edit Employee Form
    @GetMapping("/edit")
    public ModelAndView showEditForm(@RequestParam("id") int id) {
        ModelAndView mav = new ModelAndView("edit-employee");
        Employee employee = employeeService.getEmployeeById(id);
        if (employee == null) {
            ModelAndView errorMav = new ModelAndView("error");
            errorMav.addObject("errorMessage", "Employee with ID " + id + " not found!");
            return errorMav;
        }
        mav.addObject("employee", employee);
        return mav;
    }

    // 6. Update Employee (POST Mapping)
    @PostMapping("/update")
    public ModelAndView updateEmployee(@ModelAttribute("employee") Employee employee) {
        if (employee.getSalary() <= 0) {
            ModelAndView mav = new ModelAndView("edit-employee");
            mav.addObject("errorMessage", "Salary must be greater than 0!");
            mav.addObject("employee", employee);
            return mav;
        }

        employeeService.updateEmployee(employee);
        return new ModelAndView("redirect:/list");
    }

    // 7. Delete Employee
    @GetMapping("/delete")
    public ModelAndView deleteEmployee(@RequestParam("id") int id) {
        employeeService.deleteEmployee(id);
        return new ModelAndView("redirect:/list");
    }

    // 8. Search Employee (Demonstrates Method Overloading: int search vs String search)
    @GetMapping("/search")
    public ModelAndView searchEmployee(@RequestParam("query") String query) {
        ModelAndView mav = new ModelAndView("employee-list");
        List<Employee> resultList;

        if (query == null || query.trim().isEmpty()) {
            resultList = employeeService.getAllEmployees();
        } else {
            String trimmedQuery = query.trim();
            // Check if query is numeric (ID search) or string (Name search)
            try {
                int id = Integer.parseInt(trimmedQuery);
                // Call overloaded method: searchEmployee(int id)
                resultList = employeeService.searchEmployee(id);
            } catch (NumberFormatException e) {
                // Call overloaded method: searchEmployee(String name)
                resultList = employeeService.searchEmployee(trimmedQuery);
            }
        }

        mav.addObject("employees", resultList);
        mav.addObject("searchQuery", query);
        return mav;
    }

    // 9. Show Transfer Salary Page (Transaction Demo)
    @GetMapping("/transfer")
    public ModelAndView showTransferPage() {
        ModelAndView mav = new ModelAndView("transfer-salary");
        mav.addObject("employees", employeeService.getAllEmployees());
        return mav;
    }

    // 10. Execute Salary Transfer (Transaction Demo)
    @PostMapping("/transfer")
    public ModelAndView processSalaryTransfer(@RequestParam("fromId") int fromId,
                                                @RequestParam("toId") int toId,
                                                @RequestParam("amount") double amount) {
        ModelAndView mav = new ModelAndView("transfer-salary");
        mav.addObject("employees", employeeService.getAllEmployees());

        try {
            employeeService.transferSalary(fromId, toId, amount);
            mav.addObject("successMessage", "Transaction Successful! Salary transfer of Rs. " + amount + " completed.");
            // Refresh employee list after successful transfer
            mav.addObject("employees", employeeService.getAllEmployees());
        } catch (Exception e) {
            mav.addObject("errorMessage", "Transaction Failed & Rolled Back: " + e.getMessage());
        }

        return mav;
    }
}
