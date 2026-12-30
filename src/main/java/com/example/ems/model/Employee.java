package com.example.ems.model;

/**
 * Employee Model Class
 * Demonstrates Java Fundamentals: Encapsulation, Constructors, 'this' keyword, Getters/Setters, displayInfo()
 */
public class Employee {

    private int id;
    private String name;
    private String email;
    private String department;
    private double salary;

    // Default Constructor
    public Employee() {
    }

    // Parameterized Constructor using 'this' keyword
    public Employee(int id, String name, String email, String department, double salary) {
        this.id = id;
        this.name = name;
        this.email = email;
        this.department = department;
        this.salary = salary;
    }

    // Constructor without ID (used for creating new employee before DB auto-increment)
    public Employee(String name, String email, String department, double salary) {
        this.name = name;
        this.email = email;
        this.department = department;
        this.salary = salary;
    }

    // Getter and Setter Methods
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getDepartment() {
        return department;
    }

    public void setDepartment(String department) {
        this.department = department;
    }

    public double getSalary() {
        return salary;
    }

    public void setSalary(double salary) {
        this.salary = salary;
    }

    /**
     * Demonstrates method requirement from syllabus: displayInfo()
     */
    public void displayInfo() {
        System.out.println("Employee ID: " + this.id +
                ", Name: " + this.name +
                ", Email: " + this.email +
                ", Department: " + this.department +
                ", Salary: " + this.salary);
    }

    @Override
    public String toString() {
        return "Employee [id=" + id + ", name=" + name + ", email=" + email +
               ", department=" + department + ", salary=" + salary + "]";
    }
}
