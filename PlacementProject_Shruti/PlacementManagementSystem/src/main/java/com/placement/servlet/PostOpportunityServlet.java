package com.placement.servlet;

import com.placement.dao.OpportunityDAO;
import com.placement.model.Company;
import com.placement.model.Opportunity;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/company/post-opportunity")
public class PostOpportunityServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private OpportunityDAO opportunityDAO = new OpportunityDAO();
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        Company company = (Company) session.getAttribute("company");
        
        if (company == null) {
            response.sendRedirect(request.getContextPath() + "/company/login.jsp");
            return;
        }
        
        // Get form parameters
        String title = request.getParameter("title");
        String type = request.getParameter("type");
        String description = request.getParameter("description");
        String eligibility = request.getParameter("eligibility");
        String lastDate = request.getParameter("lastDate");
        
        // DEBUG: Print all received values
        System.out.println("========== POST OPPORTUNITY DEBUG ==========");
        System.out.println("Company ID: " + company.getCompanyId());
        System.out.println("Company Name: " + company.getCompanyName());
        System.out.println("Title: '" + title + "'");
        System.out.println("Type: '" + type + "'");
        System.out.println("Description: '" + description + "'");
        System.out.println("Eligibility: '" + eligibility + "'");
        System.out.println("Last Date: '" + lastDate + "'");
        System.out.println("============================================");
        
        // Check if any field is empty
        if (title == null || title.trim().isEmpty()) {
            System.out.println("❌ ERROR: Title is empty");
            request.setAttribute("error", "Title is required");
            request.getRequestDispatcher("/company/post-opportunity.jsp").forward(request, response);
            return;
        }
        
        if (type == null || type.trim().isEmpty()) {
            System.out.println("❌ ERROR: Type is empty");
            request.setAttribute("error", "Opportunity type is required");
            request.getRequestDispatcher("/company/post-opportunity.jsp").forward(request, response);
            return;
        }
        
        if (description == null || description.trim().isEmpty()) {
            System.out.println("❌ ERROR: Description is empty");
            request.setAttribute("error", "Description is required");
            request.getRequestDispatcher("/company/post-opportunity.jsp").forward(request, response);
            return;
        }
        
        if (eligibility == null || eligibility.trim().isEmpty()) {
            System.out.println("❌ ERROR: Eligibility is empty");
            request.setAttribute("error", "Eligibility criteria is required");
            request.getRequestDispatcher("/company/post-opportunity.jsp").forward(request, response);
            return;
        }
        
        if (lastDate == null || lastDate.trim().isEmpty()) {
            System.out.println("❌ ERROR: Last date is empty");
            request.setAttribute("error", "Last date is required");
            request.getRequestDispatcher("/company/post-opportunity.jsp").forward(request, response);
            return;
        }
        
        // Create opportunity object
        Opportunity opportunity = new Opportunity();
        opportunity.setCompanyId(company.getCompanyId());
        opportunity.setTitle(title.trim());
        opportunity.setType(type.trim());
        opportunity.setDescription(description.trim());
        opportunity.setEligibilityCriteria(eligibility.trim());
        opportunity.setLastDate(lastDate.trim());
        
        // Try to post
        boolean posted = opportunityDAO.postOpportunity(opportunity);
        
        if (posted) {
            System.out.println("✅ SUCCESS: Opportunity posted!");
            response.sendRedirect(request.getContextPath() + "/company/dashboard.jsp?posted=true");
        } else {
            System.out.println("❌ FAILED: Database insert returned false");
            request.setAttribute("error", "Failed to post opportunity. Please try again.");
            request.getRequestDispatcher("/company/post-opportunity.jsp").forward(request, response);
        }
    }
}