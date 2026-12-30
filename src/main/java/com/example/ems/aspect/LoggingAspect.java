package com.example.ems.aspect;

import org.aspectj.lang.ProceedingJoinPoint;
import org.aspectj.lang.annotation.Around;
import org.aspectj.lang.annotation.Aspect;
import org.aspectj.lang.annotation.Pointcut;

/**
 * LoggingAspect Class
 * Demonstrates Spring AOP concept from practical syllabus.
 * Intercepts EmployeeService methods to print execution logs.
 */
@Aspect
public class LoggingAspect {

    // Pointcut matching all methods in EmployeeService
    @Pointcut("execution(* com.example.ems.service.EmployeeService.*(..))")
    public void serviceMethods() {}

    @Around("serviceMethods()")
    public Object logExecution(ProceedingJoinPoint joinPoint) throws Throwable {
        String methodName = joinPoint.getSignature().getName();

        System.out.println("==================================================");
        System.out.println("[AOP LOG] Transaction Started for method: " + methodName);
        
        Object result;
        try {
            result = joinPoint.proceed();
            System.out.println("[AOP LOG] Method Executed successfully: " + methodName);
        } catch (Throwable t) {
            System.out.println("[AOP LOG] Method Executed with ERROR: " + methodName + " - " + t.getMessage());
            throw t;
        } finally {
            System.out.println("[AOP LOG] Transaction Ends for method: " + methodName);
            System.out.println("==================================================");
        }

        return result;
    }
}
