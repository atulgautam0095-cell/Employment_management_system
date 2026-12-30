package com.example.ems.service;

import com.example.ems.dao.EmployeeDAO;
import com.example.ems.model.Employee;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

/**
 * Employee Service Implementation
 * Demonstrates Constructor-based Dependency Injection & Spring Transaction Management (@Transactional)
 */
public class EmployeeServiceImpl implements EmployeeService {

    private final EmployeeDAO employeeDAO;

    // Constructor-based Dependency Injection (Specifically required by Practical Syllabus)
    public EmployeeServiceImpl(EmployeeDAO employeeDAO) {
        this.employeeDAO = employeeDAO;
    }

    @Override
    public void addEmployee(Employee employee) {
        employeeDAO.addEmployee(employee);
    }

    @Override
    public List<Employee> getAllEmployees() {
        return employeeDAO.getAllEmployees();
    }

    @Override
    public Employee getEmployeeById(int id) {
        return employeeDAO.getEmployeeById(id);
    }

    // Method Overloading: Delegate to DAO search(int)
    @Override
    public List<Employee> searchEmployee(int id) {
        return employeeDAO.searchEmployee(id);
    }

    // Method Overloading: Delegate to DAO search(String)
    @Override
    public List<Employee> searchEmployee(String name) {
        return employeeDAO.searchEmployee(name);
    }

    @Override
    public void updateEmployee(Employee employee) {
        employeeDAO.updateEmployee(employee);
    }

    @Override
    public void deleteEmployee(int id) {
        employeeDAO.deleteEmployee(id);
    }

    /**
     * Demonstrates Spring Transaction Management from syllabus.
     * Both operations (deduct from sender, credit to receiver) execute in one atomic transaction.
     * If an exception occurs, the transaction rolls back completely.
     */
    @Override
    @Transactional
    public void transferSalary(int fromEmployeeId, int toEmployeeId, double amount) {
        if (amount <= 0) {
            throw new IllegalArgumentException("Transfer amount must be greater than zero.");
        }
        if (fromEmployeeId == toEmployeeId) {
            throw new IllegalArgumentException("Sender and receiver cannot be the same employee.");
        }

        Employee sender = employeeDAO.getEmployeeById(fromEmployeeId);
        Employee receiver = employeeDAO.getEmployeeById(toEmployeeId);

        if (sender == null) {
            throw new RuntimeException("Sender Employee with ID " + fromEmployeeId + " not found!");
        }
        if (receiver == null) {
            throw new RuntimeException("Receiver Employee with ID " + toEmployeeId + " not found!");
        }
        if (sender.getSalary() < amount) {
            throw new RuntimeException("Insufficient salary balance for Employee ID " + fromEmployeeId + "! Current Salary: " + sender.getSalary() + ", Attempted Transfer: " + amount);
        }

        // Deduct from sender
        double newSenderSalary = sender.getSalary() - amount;
        employeeDAO.updateSalary(fromEmployeeId, newSenderSalary);

        // Credit to receiver
        double newReceiverSalary = receiver.getSalary() + amount;
        employeeDAO.updateSalary(toEmployeeId, newReceiverSalary);
    }
}
