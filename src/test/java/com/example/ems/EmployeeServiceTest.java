package com.example.ems;

import com.example.ems.model.Employee;
import com.example.ems.service.EmployeeService;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.test.context.junit4.SpringRunner;

import java.util.List;

import static org.junit.Assert.*;

@RunWith(SpringRunner.class)
@SpringBootTest
public class EmployeeServiceTest {

    @Autowired
    private EmployeeService employeeService;

    @Test
    public void testGetAllEmployees() {
        List<Employee> list = employeeService.getAllEmployees();
        assertNotNull(list);
        assertTrue(list.size() >= 4);
    }

    @Test
    public void testGetEmployeeById() {
        Employee emp = employeeService.getEmployeeById(1);
        assertNotNull(emp);
        assertEquals("Rahul Sharma", emp.getName());
    }

    @Test
    public void testMethodOverloadingSearch() {
        // Test 1: Search by ID (int)
        List<Employee> byId = employeeService.searchEmployee(1);
        assertEquals(1, byId.size());
        assertEquals("Rahul Sharma", byId.get(0).getName());

        // Test 2: Search by Name (String)
        List<Employee> byName = employeeService.searchEmployee("Priya");
        assertFalse(byName.isEmpty());
        assertEquals("Priya Singh", byName.get(0).getName());
    }

    @Test
    public void testAddAndUpdateEmployee() {
        Employee newEmp = new Employee("Karan Gupta", "karan@example.com", "Testing", 45000.00);
        employeeService.addEmployee(newEmp);

        List<Employee> searchResult = employeeService.searchEmployee("Karan Gupta");
        assertFalse(searchResult.isEmpty());
        Employee inserted = searchResult.get(0);
        assertEquals("Testing", inserted.getDepartment());

        // Update
        inserted.setSalary(52000.00);
        employeeService.updateEmployee(inserted);

        Employee updated = employeeService.getEmployeeById(inserted.getId());
        assertEquals(52000.00, updated.getSalary(), 0.01);

        // Delete
        employeeService.deleteEmployee(inserted.getId());
        assertNull(employeeService.getEmployeeById(inserted.getId()));
    }

    @Test
    public void testSuccessfulSalaryTransfer() {
        Employee senderBefore = employeeService.getEmployeeById(1); // Rahul (65000)
        Employee receiverBefore = employeeService.getEmployeeById(2); // Priya (55000)

        double transferAmount = 5000.00;
        employeeService.transferSalary(1, 2, transferAmount);

        Employee senderAfter = employeeService.getEmployeeById(1);
        Employee receiverAfter = employeeService.getEmployeeById(2);

        assertEquals(senderBefore.getSalary() - transferAmount, senderAfter.getSalary(), 0.01);
        assertEquals(receiverBefore.getSalary() + transferAmount, receiverAfter.getSalary(), 0.01);
    }

    @Test
    public void testFailedSalaryTransferRollback() {
        Employee senderBefore = employeeService.getEmployeeById(2); // Priya (~60000)
        double initialSenderSalary = senderBefore.getSalary();

        // Attempt transfer exceeding current balance -> Should throw Exception and ROLLBACK
        double excessiveAmount = 999999.00;
        try {
            employeeService.transferSalary(2, 1, excessiveAmount);
            fail("Expected RuntimeException due to insufficient balance!");
        } catch (RuntimeException e) {
            assertTrue(e.getMessage().contains("Insufficient salary balance"));
        }

        // Verify balance remains unchanged due to transaction rollback
        Employee senderAfter = employeeService.getEmployeeById(2);
        assertEquals(initialSenderSalary, senderAfter.getSalary(), 0.01);
    }
}
