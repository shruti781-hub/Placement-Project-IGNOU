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

@WebServlet("/company/update-profile")
public class UpdateCompanyProfileServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private CompanyDAO companyDAO = new CompanyDAO();
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        Company company = (Company) session.getAttribute("company");
        
        if (company == null) {
            response.sendRedirect(request.getContextPath() + "/company/login.jsp");
            return;
        }
        
        String location = request.getParameter("location");
        String contactPerson = request.getParameter("contactPerson");
        String contactNo = request.getParameter("contactNo");
        String profile = request.getParameter("profile");
        
        company.setLocation(location);
        company.setContactPerson(contactPerson);
        company.setContactNo(contactNo);
        company.setProfile(profile);
        
        boolean updated = companyDAO.updateCompany(company);
        
        if (updated) {
            // Update session with new company info
            session.setAttribute("company", company);
            response.sendRedirect(request.getContextPath() + "/company/profile.jsp?updated=true");
        } else {
            request.setAttribute("error", "Failed to update profile");
            request.getRequestDispatcher("/company/profile.jsp").forward(request, response);
        }
    }
}