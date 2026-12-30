package com.example.ems.dao;

import com.example.ems.model.Employee;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

/**
 * Employee DAO Implementation
 * Demonstrates Spring JDBC (JdbcTemplate), RowMapper, and Setter-based Injection
 */
public class EmployeeDAOImpl implements EmployeeDAO {

    private JdbcTemplate jdbcTemplate;

    // Setter method for Dependency Injection (Setter Injection demo)
    public void setJdbcTemplate(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    // RowMapper to map SQL ResultSet rows to Employee object
    private static final class EmployeeRowMapper implements RowMapper<Employee> {
        @Override
        public Employee mapRow(ResultSet rs, int rowNum) throws SQLException {
            Employee emp = new Employee();
            emp.setId(rs.getInt("id"));
            emp.setName(rs.getString("name"));
            emp.setEmail(rs.getString("email"));
            emp.setDepartment(rs.getString("department"));
            emp.setSalary(rs.getDouble("salary"));
            return emp;
        }
    }

    @Override
    public void addEmployee(Employee employee) {
        String sql = "INSERT INTO employees (name, email, department, salary) VALUES (?, ?, ?, ?)";
        jdbcTemplate.update(sql, employee.getName(), employee.getEmail(), employee.getDepartment(), employee.getSalary());
    }

    @Override
    public List<Employee> getAllEmployees() {
        String sql = "SELECT * FROM employees ORDER BY id ASC";
        return jdbcTemplate.query(sql, new EmployeeRowMapper());
    }

    @Override
    public Employee getEmployeeById(int id) {
        String sql = "SELECT * FROM employees WHERE id = ?";
        List<Employee> list = jdbcTemplate.query(sql, new Object[]{id}, new EmployeeRowMapper());
        return list.isEmpty() ? null : list.get(0);
    }

    // Method Overloading: Search by ID
    @Override
    public List<Employee> searchEmployee(int id) {
        String sql = "SELECT * FROM employees WHERE id = ?";
        return jdbcTemplate.query(sql, new Object[]{id}, new EmployeeRowMapper());
    }

    // Method Overloading: Search by Name (case-insensitive substring match)
    @Override
    public List<Employee> searchEmployee(String name) {
        String sql = "SELECT * FROM employees WHERE LOWER(name) LIKE LOWER(?)";
        return jdbcTemplate.query(sql, new Object[]{"%" + name + "%"}, new EmployeeRowMapper());
    }

    @Override
    public void updateEmployee(Employee employee) {
        String sql = "UPDATE employees SET name = ?, email = ?, department = ?, salary = ? WHERE id = ?";
        jdbcTemplate.update(sql, employee.getName(), employee.getEmail(), employee.getDepartment(), employee.getSalary(), employee.getId());
    }

    @Override
    public void deleteEmployee(int id) {
        String sql = "DELETE FROM employees WHERE id = ?";
        jdbcTemplate.update(sql, id);
    }

    @Override
    public void updateSalary(int id, double newSalary) {
        String sql = "UPDATE employees SET salary = ? WHERE id = ?";
        jdbcTemplate.update(sql, newSalary, id);
    }
}
