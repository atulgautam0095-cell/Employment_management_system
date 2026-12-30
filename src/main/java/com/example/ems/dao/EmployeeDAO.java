package com.example.ems.dao;

import com.example.ems.model.Employee;
import java.util.List;

/**
 * Employee DAO Interface
 * Demonstrates Java Interfaces concept from practical syllabus
 */
public interface EmployeeDAO {

    void addEmployee(Employee employee);

    List<Employee> getAllEmployees();

    Employee getEmployeeById(int id);

    // Method Overloading concept: search by ID
    List<Employee> searchEmployee(int id);

    // Method Overloading concept: search by Name
    List<Employee> searchEmployee(String name);

    void updateEmployee(Employee employee);

    void deleteEmployee(int id);

    void updateSalary(int id, double newSalary);
}
