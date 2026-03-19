<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.placement.model.Company" %>
<%@ page import="com.placement.dao.OpportunityDAO" %>
<%@ page import="com.placement.dao.ApplicationDAO" %>
<%@ page import="com.placement.model.Opportunity" %>
<%@ page import="java.util.List" %>
<%
    Company company = (Company) session.getAttribute("company");
    if (company == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    OpportunityDAO oppDAO = new OpportunityDAO();
    ApplicationDAO appDAO = new ApplicationDAO();
    
    List<Opportunity> opportunities = oppDAO.getOpportunitiesByCompany(company.getCompanyId());
    
    int totalApplications = 0;
    for (Opportunity opp : opportunities) {
        totalApplications += appDAO.getApplicationsByOpportunity(opp.getOpportunityId()).size();
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Company Dashboard - Placement System</title>
    <link rel="stylesheet" href="../css/style.css">
</head>
<body>
    <div class="navbar">
        <div class="container">
            <h2>🏢 <%= company.getCompanyName() %></h2>
            <div class="nav-links">
                <span>Welcome, <%= company.getContactPerson() %>!</span>
                <a href="dashboard.jsp">Dashboard</a>
                <a href="post-opportunity.jsp">Post Opportunity</a>
                <a href="my-postings.jsp">My Postings</a>
                <a href="profile.jsp">Profile</a>
                <a href="../logout">Logout</a>
            </div>
        </div>
    </div>
    
    <div class="container">
        <% if (request.getParameter("posted") != null) { %>
            <div class="alert alert-success">
                Opportunity posted successfully! It will be visible to students.
            </div>
        <% } %>
        
        <% if (company.getStatus().equals("pending")) { %>
            <div class="alert alert-info">
                Your account is pending admin approval. You can post opportunities, but they won't be visible to students until approved.
            </div>
        <% } %>
        
        <div class="stats-container">
            <div class="stat-card">
                <h3>Total Postings</h3>
                <div class="stat-number"><%= opportunities.size() %></div>
            </div>
            <div class="stat-card">
                <h3>Total Applications</h3>
                <div class="stat-number"><%= totalApplications %></div>
            </div>
            <div class="stat-card">
                <h3>Status</h3>
                <div class="stat-number"><%= company.getStatus() %></div>
            </div>
        </div>
        
        <h2>Your Recent Opportunities</h2>
        
        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th>Title</th>
                        <th>Type</th>
                        <th>Last Date</th>
                        <th>Status</th>
                        <th>Applications</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <% if (opportunities.isEmpty()) { %>
                        <tr>
                            <td colspan="6" style="text-align: center;">
                                No opportunities posted yet. 
                                <a href="post-opportunity.jsp">Post your first opportunity</a>
                            </td>
                        </tr>
                    <% } else { %>
                        <% for (Opportunity opp : opportunities) { 
                            int appCount = appDAO.getApplicationsByOpportunity(opp.getOpportunityId()).size();
                        %>
                            <tr>
                                <td><%= opp.getTitle() %></td>
                                <td><span style="background: #e2e8f0; padding: 3px 10px; border-radius: 15px;"><%= opp.getType() %></span></td>
                                <td><%= opp.getLastDate() %></td>
                                <td><%= opp.getStatus() %></td>
                                <td><%= appCount %></td>
                                <td>
                                    <a href="view-applicants.jsp?opportunity_id=<%= opp.getOpportunityId() %>" 
                                       class="btn-student" style="padding: 3px 8px;">View Applicants</a>
                                </td>
                            </tr>
                        <% } %>
                    <% } %>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>