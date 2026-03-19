package com.placement.servlet;

import com.placement.dao.CompanyDAO;
import com.placement.model.Company;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/company/register")
public class CompanyRegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private CompanyDAO companyDAO = new CompanyDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        request.getRequestDispatcher("/company/register.jsp").forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String companyName = request.getParameter("companyName");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String location = request.getParameter("location");
        String contactPerson = request.getParameter("contactPerson");
        String contactNo = request.getParameter("contactNo");
        String profile = request.getParameter("profile");
        
        // Validation
        if (companyName == null || companyName.trim().isEmpty() ||
            email == null || email.trim().isEmpty() ||
            password == null || password.trim().isEmpty()) {
            request.setAttribute("error", "All fields are required");
            request.getRequestDispatcher("/company/register.jsp").forward(request, response);
            return;
        }
        
        // Check if email exists
        if (companyDAO.isEmailExists(email)) {
            request.setAttribute("error", "Email already registered. Please use a different email.");
            request.getRequestDispatcher("/company/register.jsp").forward(request, response);
            return;
        }
        
        Company company = new Company(companyName, email, password, location, contactPerson, contactNo, profile);
        
        boolean registered = companyDAO.registerCompany(company);
        
        if (registered) {
            response.sendRedirect(request.getContextPath() + "/company/login.jsp?registered=true");
        } else {
            request.setAttribute("error", "Registration failed. Please try again.");
            request.getRequestDispatcher("/company/register.jsp").forward(request, response);
        }
    }
}