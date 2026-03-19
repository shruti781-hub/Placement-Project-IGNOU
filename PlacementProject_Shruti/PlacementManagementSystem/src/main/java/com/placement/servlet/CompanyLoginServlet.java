package com.placement.servlet;

import com.placement.dao.CompanyDAO;
import com.placement.model.Company;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/company/login")
public class CompanyLoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private CompanyDAO companyDAO = new CompanyDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        request.getRequestDispatcher("/company/login.jsp").forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        
        Company company = companyDAO.validateCompany(email, password);
        
        if (company != null) {
            HttpSession session = request.getSession();
            session.setAttribute("company", company);
            session.setAttribute("userType", "company");
            response.sendRedirect(request.getContextPath() + "/company/dashboard.jsp");
        } else {
            request.setAttribute("error", "Invalid email or password");
            request.getRequestDispatcher("/company/login.jsp").forward(request, response);
        }
    }
}