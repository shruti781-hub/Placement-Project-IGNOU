package com.placement.servlet;

import com.placement.dao.CompanyDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/admin/delete-company")
public class DeleteCompanyServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private CompanyDAO companyDAO = new CompanyDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        System.out.println("========== DELETE COMPANY ==========");
        
        String idParam = request.getParameter("id");
        System.out.println("Company ID to delete: " + idParam);
        
        if (idParam != null && !idParam.trim().isEmpty()) {
            try {
                int companyId = Integer.parseInt(idParam);
                
                // First check if company exists
                if (companyDAO.getCompanyById(companyId) == null) {
                    System.out.println("❌ Company not found with ID: " + companyId);
                    response.sendRedirect(request.getContextPath() + "/admin/companies.jsp?error=not_found");
                    return;
                }
                
                boolean deleted = companyDAO.deleteCompany(companyId);
                
                if (deleted) {
                    System.out.println("✅ Company deleted successfully: " + companyId);
                    response.sendRedirect(request.getContextPath() + "/admin/companies.jsp?deleted=true");
                } else {
                    System.out.println("❌ Failed to delete company: " + companyId);
                    response.sendRedirect(request.getContextPath() + "/admin/companies.jsp?error=delete_failed");
                }
                
            } catch (NumberFormatException e) {
                System.out.println("❌ Invalid ID format: " + idParam);
                response.sendRedirect(request.getContextPath() + "/admin/companies.jsp?error=invalid_id");
            }
        } else {
            System.out.println("❌ Missing company ID");
            response.sendRedirect(request.getContextPath() + "/admin/companies.jsp?error=missing_id");
        }
    }
}