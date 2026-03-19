package com.placement.servlet;

import com.placement.dao.StudentDAO;
import com.placement.model.Student;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/student/register")
public class StudentRegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private StudentDAO studentDAO = new StudentDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // Show registration page
        request.getRequestDispatcher("/student/register.jsp").forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Get form parameters
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String course = request.getParameter("course");
        String yearStr = request.getParameter("year");
        String department = request.getParameter("department");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");
        
        // Basic validation
        if (name == null || name.trim().isEmpty() ||
            email == null || email.trim().isEmpty() ||
            password == null || password.trim().isEmpty()) {
            request.setAttribute("error", "All fields are required");
            request.getRequestDispatcher("/student/register.jsp").forward(request, response);
            return;
        }
        
        // Check if email already exists
        if (studentDAO.isEmailExists(email)) {
            request.setAttribute("error", "Email already registered. Please use a different email or login.");
            request.getRequestDispatcher("/student/register.jsp").forward(request, response);
            return;
        }
        
        // Parse year
        int year = 1;
        try {
            year = Integer.parseInt(yearStr);
        } catch (NumberFormatException e) {
            year = 1;
        }
        
        // Create student object
        Student student = new Student(name, email, password, course, year, department, phone, address);
        
        // Register student
        boolean registered = studentDAO.registerStudent(student);
        
        if (registered) {
            // Redirect to login page with success message
            response.sendRedirect(request.getContextPath() + "/student/login.jsp?registered=true");
        } else {
            request.setAttribute("error", "Registration failed. Please try again.");
            request.getRequestDispatcher("/student/register.jsp").forward(request, response);
        }
    }
}