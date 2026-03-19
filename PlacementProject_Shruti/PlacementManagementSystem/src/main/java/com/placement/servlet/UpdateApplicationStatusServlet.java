package com.placement.servlet;

import com.placement.dao.ApplicationDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/company/update-application-status")
public class UpdateApplicationStatusServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private ApplicationDAO applicationDAO = new ApplicationDAO();
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        System.out.println("========== UPDATE APPLICATION STATUS ==========");
        
        try {
            // Get parameters
            String applicationIdStr = request.getParameter("applicationId");
            String status = request.getParameter("status");
            String opportunityIdStr = request.getParameter("opportunityId");
            
            System.out.println("applicationId: " + applicationIdStr);
            System.out.println("status: " + status);
            System.out.println("opportunityId: " + opportunityIdStr);
            
            // Validate parameters
            if (applicationIdStr == null || status == null || opportunityIdStr == null) {
                System.out.println("❌ Missing parameters");
                response.sendRedirect(request.getContextPath() + "/company/my-postings.jsp?error=missing_params");
                return;
            }
            
            int applicationId = Integer.parseInt(applicationIdStr);
            int opportunityId = Integer.parseInt(opportunityIdStr);
            
            // Update status
            boolean updated = applicationDAO.updateApplicationStatus(applicationId, status);
            
            if (updated) {
                System.out.println("✅ Status updated successfully");
                response.sendRedirect(request.getContextPath() + "/company/view-applicants.jsp?opportunity_id=" + opportunityId + "&updated=true");
            } else {
                System.out.println("❌ Update failed");
                response.sendRedirect(request.getContextPath() + "/company/view-applicants.jsp?opportunity_id=" + opportunityId + "&error=update_failed");
            }
            
        } catch (NumberFormatException e) {
            System.out.println("❌ Invalid number format: " + e.getMessage());
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/company/my-postings.jsp?error=invalid_id");
        } catch (Exception e) {
            System.out.println("❌ Unexpected error: " + e.getMessage());
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/company/my-postings.jsp?error=true");
        }
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // Redirect GET requests to POST handler
        doPost(request, response);
    }
}