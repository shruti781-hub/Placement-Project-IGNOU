package com.placement.servlet;

import com.placement.dao.CompanyDAO;
import com.placement.model.Company;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/admin/update-company")
public class UpdateCompanyServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private CompanyDAO companyDAO = new CompanyDAO();
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            int companyId = Integer.parseInt(request.getParameter("companyId"));
            String companyName = request.getParameter("companyName");
            String location = request.getParameter("location");
            String contactPerson = request.getParameter("contactPerson");
            String contactNo = request.getParameter("contactNo");
            String profile = request.getParameter("profile");
            String status = request.getParameter("status");
            
            Company company = new Company();
            company.setCompanyId(companyId);
            company.setCompanyName(companyName);
            company.setLocation(location);
            company.setContactPerson(contactPerson);
            company.setContactNo(contactNo);
            company.setProfile(profile);
            company.setStatus(status);
            
            boolean updated = companyDAO.adminUpdateCompany(company);
            
            if (updated) {
                response.sendRedirect(request.getContextPath() + "/admin/companies.jsp?updated=true");
            } else {
                response.sendRedirect(request.getContextPath() + "/admin/edit-company.jsp?id=" + companyId + "&error=true");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/admin/companies.jsp?error=update_failed");
        }
    }
}