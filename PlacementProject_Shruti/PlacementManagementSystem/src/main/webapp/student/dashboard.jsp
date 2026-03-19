<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.placement.model.Student" %>
<%@ page import="com.placement.dao.OpportunityDAO" %>
<%@ page import="com.placement.dao.ApplicationDAO" %>
<%@ page import="com.placement.model.Opportunity" %>
<%@ page import="java.util.List" %>
<%
    Student student = (Student) session.getAttribute("student");
    if (student == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    OpportunityDAO oppDAO = new OpportunityDAO();
    ApplicationDAO appDAO = new ApplicationDAO();
    
    List<Opportunity> opportunities = oppDAO.getAllOpenOpportunities();
    int applicationCount = appDAO.getApplicationsByStudent(student.getStudentId()).size();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Dashboard - Placement System</title>
    <link rel="stylesheet" href="../css/style.css">
</head>
<body>
    <div class="navbar">
        <div class="container">
            <h2>🎓 Placement System</h2>
            <div class="nav-links">
                <span>Welcome, <%= student.getName() %>!</span>
                <a href="dashboard.jsp">Dashboard</a>
                <a href="profile.jsp">Profile</a>
                <a href="my-applications.jsp">My Applications</a>
                <a href="../logout">Logout</a>
            </div>
        </div>
    </div>
    
    <div class="container">
        <% if (request.getParameter("applied") != null) { %>
            <div class="alert alert-success">
                ✅ Successfully applied for the opportunity!
            </div>
        <% } %>
        
        <% if (request.getParameter("error") != null) { %>
            <div class="alert alert-error">
                ❌ Error applying. You may have already applied for this opportunity.
            </div>
        <% } %>
        
        <div class="stats-container">
            <div class="stat-card">
                <h3>Available Opportunities</h3>
                <div class="stat-number"><%= opportunities.size() %></div>
            </div>
            <div class="stat-card">
                <h3>My Applications</h3>
                <div class="stat-number"><%= applicationCount %></div>
            </div>
            <div class="stat-card">
                <h3>Profile Status</h3>
                <div class="stat-number"><%= student.getStatus() %></div>
            </div>
        </div>
        
        <h2>📋 Available Opportunities</h2>
        
        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th>Title</th>
                        <th>Company</th>
                        <th>Type</th>
                        <th>Eligibility</th>
                        <th>Last Date</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <% if (opportunities.isEmpty()) { %>
                        <tr>
                            <td colspan="6" style="text-align: center; padding: 30px;">
                                No opportunities available at the moment. Please check back later.
                            </td>
                        </tr>
                    <% } else { %>
                        <% for (Opportunity opp : opportunities) { 
                            boolean alreadyApplied = appDAO.hasApplied(student.getStudentId(), opp.getOpportunityId());
                        %>
                            <tr>
                                <td><strong><%= opp.getTitle() %></strong></td>
                                <td><%= opp.getCompanyName() %></td>
                                <td><span style="background: #e2e8f0; padding: 3px 10px; border-radius: 15px;"><%= opp.getType() %></span></td>
                                <td><%= opp.getEligibilityCriteria() %></td>
                                <td><%= opp.getLastDate() %></td>
                                <td>
                                    <% if (alreadyApplied) { %>
                                        <span style="background: #c6f6d5; padding: 5px 10px; border-radius: 5px; color: #22543d;">
                                            ✅ Applied
                                        </span>
                                    <% } else { %>
                                        <a href="apply.jsp?opportunity_id=<%= opp.getOpportunityId() %>" 
                                           class="btn-student" style="padding: 5px 15px;">Apply Now</a>
                                    <% } %>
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