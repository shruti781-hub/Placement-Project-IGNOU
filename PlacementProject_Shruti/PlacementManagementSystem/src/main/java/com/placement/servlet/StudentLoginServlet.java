package com.placement.servlet;

import com.placement.dao.StudentDAO;
import com.placement.model.Student;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/student/login")
public class StudentLoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private StudentDAO studentDAO = new StudentDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // Show login page
        request.getRequestDispatcher("/student/login.jsp").forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        
        // Basic validation
        if (email == null || email.trim().isEmpty() || password == null || password.trim().isEmpty()) {
            request.setAttribute("error", "Email and password are required");
            request.getRequestDispatcher("/student/login.jsp").forward(request, response);
            return;
        }
        
        // Validate student
        Student student = studentDAO.validateStudent(email, password);
        
        if (student != null) {
            if ("approved".equals(student.getStatus())) {
                // Login success - create session
                HttpSession session = request.getSession();
                session.setAttribute("student", student);
                session.setAttribute("userType", "student");
                response.sendRedirect(request.getContextPath() + "/student/dashboard.jsp");
            } else if ("pending".equals(student.getStatus())) {
                request.setAttribute("error", "Your account is pending approval. Please wait for admin approval.");
                request.getRequestDispatcher("/student/login.jsp").forward(request, response);
            } else {
                request.setAttribute("error", "Your account has been rejected. Contact admin for details.");
                request.getRequestDispatcher("/student/login.jsp").forward(request, response);
            }
        } else {
            // Login failed
            request.setAttribute("error", "Invalid email or password");
            request.getRequestDispatcher("/student/login.jsp").forward(request, response);
        }
    }
}