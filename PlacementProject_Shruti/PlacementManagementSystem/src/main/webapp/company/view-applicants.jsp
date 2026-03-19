<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.placement.model.Company" %>
<%@ page import="com.placement.model.Application" %>
<%@ page import="com.placement.dao.ApplicationDAO" %>
<%@ page import="com.placement.dao.OpportunityDAO" %>
<%@ page import="com.placement.model.Opportunity" %>
<%@ page import="java.util.List" %>
<%
    Company company = (Company) session.getAttribute("company");
    if (company == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    String oppIdParam = request.getParameter("opportunity_id");
    if (oppIdParam == null) {
        response.sendRedirect("my-postings.jsp");
        return;
    }
    
    int opportunityId = Integer.parseInt(oppIdParam);
    
    OpportunityDAO oppDAO = new OpportunityDAO();
    ApplicationDAO appDAO = new ApplicationDAO();
    
    Opportunity opportunity = oppDAO.getOpportunityById(opportunityId);
    
    // Verify this opportunity belongs to this company
    if (opportunity == null || opportunity.getCompanyId() != company.getCompanyId()) {
        response.sendRedirect("my-postings.jsp");
        return;
    }
    
    List<Application> applications = appDAO.getApplicationsByOpportunity(opportunityId);
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>View Applicants - Placement System</title>
    <link rel="stylesheet" href="../css/style.css">
    <style>
        .status-select {
            padding: 5px;
            border-radius: 5px;
            border: 1px solid #ddd;
            cursor: pointer;
        }
        .update-btn {
            background: #4299e1;
            color: white;
            border: none;
            padding: 5px 10px;
            border-radius: 3px;
            cursor: pointer;
            font-size: 12px;
        }
        .update-btn:hover {
            background: #3182ce;
        }
    </style>
</head>
<body>
    <div class="navbar">
        <div class="container">
            <h2>🏢 <%= company.getCompanyName() %></h2>
            <div class="nav-links">
                <a href="dashboard.jsp">Dashboard</a>
                <a href="post-opportunity.jsp">Post Opportunity</a>
                <a href="my-postings.jsp">My Postings</a>
                <a href="profile.jsp">Profile</a>
                <a href="../logout">Logout</a>
            </div>
        </div>
    </div>
    
    <div class="container">
        <% if (request.getParameter("updated") != null) { %>
            <div class="alert alert-success">Application status updated successfully!</div>
        <% } %>
        
        <h2>Applicants for: <%= opportunity.getTitle() %></h2>
        
        <div style="background: #f7fafc; padding: 15px; border-radius: 10px; margin-bottom: 20px;">
            <p><strong>Type:</strong> <%= opportunity.getType() %> | 
               <strong>Last Date:</strong> <%= opportunity.getLastDate() %> | 
               <strong>Status:</strong> <span style="background: <%= opportunity.getStatus().equals("Open") ? "#c6f6d5" : "#fed7d7" %>; padding: 3px 10px; border-radius: 15px;"><%= opportunity.getStatus() %></span></p>
            <p><strong>Total Applicants:</strong> <%= applications.size() %></p>
        </div>
        
        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th>Student Name</th>
                        <th>Applied Date</th>
                        <th>Current Status</th>
                        <th>Update Status</th>
                    </tr>
                </thead>
                <tbody>
                    <% if (applications.isEmpty()) { %>
                        <tr>
                            <td colspan="4" style="text-align: center; padding: 40px;">
                                No applications received yet for this opportunity.
                            </td>
                        </tr>
                    <% } else { %>
                        <% for (Application app : applications) { %>
                            <tr>
                                <td><strong><%= app.getStudentName() %></strong></td>
                                <td><%= app.getApplicationDate() %></td>
                                <td>
                                    <% 
                                        String status = app.getStatus();
                                        String bgColor = "#e2e8f0";
                                        if ("Shortlisted".equals(status)) bgColor = "#c6f6d5";
                                        else if ("Selected".equals(status)) bgColor = "#9ae6b4";
                                        else if ("Rejected".equals(status)) bgColor = "#fed7d7";
                                    %>
                                    <span style="background: <%= bgColor %>; padding: 5px 15px; border-radius: 20px; display: inline-block;">
                                        <%= status %>
                                    </span>
                                </td>
                                <td>
    <form action="update-application-status" method="post" style="display: flex; gap: 5px;">
        <input type="hidden" name="applicationId" value="<%= app.getApplicationId() %>">
        <input type="hidden" name="opportunityId" value="<%= opportunityId %>">
        <select name="status" class="status-select" style="padding: 5px; border-radius: 5px; border: 1px solid #ddd;">
            <option value="Applied" <%= "Applied".equals(app.getStatus()) ? "selected" : "" %>>Applied</option>
            <option value="Shortlisted" <%= "Shortlisted".equals(app.getStatus()) ? "selected" : "" %>>Shortlist</option>
            <option value="Selected" <%= "Selected".equals(app.getStatus()) ? "selected" : "" %>>Select</option>
            <option value="Rejected" <%= "Rejected".equals(app.getStatus()) ? "selected" : "" %>>Reject</option>
        </select>
        <button type="submit" style="background: #4299e1; color: white; border: none; padding: 5px 10px; border-radius: 3px; cursor: pointer;">Update</button>
    </form>
</td>
                            </tr>
                        <% } %>
                    <% } %>
                </tbody>
            </table>
        </div>
        
        <div style="text-align: center; margin-top: 20px;">
            <a href="my-postings.jsp" class="btn-outline">← Back to My Postings</a>
        </div>
    </div>
</body>
</html>