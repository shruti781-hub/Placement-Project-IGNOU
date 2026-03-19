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
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Postings - Placement System</title>
    <link rel="stylesheet" href="../css/style.css">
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
        <h2>All Your Postings</h2>
        
        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th>Title</th>
                        <th>Type</th>
                        <th>Posted Date</th>
                        <th>Last Date</th>
                        <th>Status</th>
                        <th>Applications</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <% if (opportunities.isEmpty()) { %>
                        <tr>
                            <td colspan="7" style="text-align: center;">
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
                                <td><%= opp.getType() %></td>
                                <td><%= opp.getCreatedAt() != null ? opp.getCreatedAt() : "N/A" %></td>
                                <td><%= opp.getLastDate() %></td>
                                <td>
                                    <span style="background: <%= opp.getStatus().equals("Open") ? "#c6f6d5" : "#fed7d7" %>; 
                                                 padding: 3px 10px; border-radius: 15px;">
                                        <%= opp.getStatus() %>
                                    </span>
                                </td>
                                <td><%= appCount %></td>
                                <td>
                                    <a href="view-applicants.jsp?opportunity_id=<%= opp.getOpportunityId() %>" 
                                       class="btn-student" style="padding: 3px 8px;">View</a>
                                </td>
                            </tr>
                        <% } %>
                    <% } %>
                </tbody>
            </table>
        </div>
        
        <div style="text-align: center; margin-top: 20px;">
            <a href="post-opportunity.jsp" class="btn-student">Post New Opportunity</a>
        </div>
    </div>
</body>
</html>