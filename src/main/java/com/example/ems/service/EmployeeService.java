package com.example.ems.service;

import com.example.ems.model.Employee;
import java.util.List;

/**
 * Employee Service Interface
 * Defines business logic contract
 */
public interface EmployeeService {

    void addEmployee(Employee employee);

    List<Employee> getAllEmployees();

    Employee getEmployeeById(int id);

    // Method Overloading: Search by ID
    List<Employee> searchEmployee(int id);

    // Method Overloading: Search by Name
    List<Employee> searchEmployee(String name);

    void updateEmployee(Employee employee);

    void deleteEmployee(int id);

    // Transactional Demonstration method
    void transferSalary(int fromEmployeeId, int toEmployeeId, double amount);
}
