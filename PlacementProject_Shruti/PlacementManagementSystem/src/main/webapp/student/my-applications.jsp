<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.placement.model.Student" %>
<%@ page import="com.placement.dao.ApplicationDAO" %>
<%@ page import="com.placement.model.Application" %>
<%@ page import="java.util.List" %>
<%
    Student student = (Student) session.getAttribute("student");
    if (student == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    ApplicationDAO appDAO = new ApplicationDAO();
    List<Application> applications = appDAO.getApplicationsByStudent(student.getStudentId());
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Applications - Placement System</title>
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
        <h2>📝 My Applications</h2>
        
        <div class="stats-container" style="grid-template-columns: repeat(3, 1fr); margin-bottom: 30px;">
            <div class="stat-card">
                <h3>Total Applications</h3>
                <div class="stat-number"><%= applications.size() %></div>
            </div>
            <div class="stat-card">
                <h3>Pending</h3>
                <div class="stat-number">
                    <%= applications.stream().filter(a -> "Applied".equals(a.getStatus())).count() %>
                </div>
            </div>
            <div class="stat-card">
                <h3>Selected/Shortlisted</h3>
                <div class="stat-number">
                    <%= applications.stream().filter(a -> "Shortlisted".equals(a.getStatus()) || "Selected".equals(a.getStatus())).count() %>
                </div>
            </div>
        </div>
        
        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th>#</th>
                        <th>Opportunity</th>
                        <th>Company</th>
                        <th>Applied Date</th>
                        <th>Status</th>
                    </tr>
                </thead>
                <tbody>
                    <% if (applications.isEmpty()) { %>
                        <tr>
                            <td colspan="5" style="text-align: center; padding: 40px;">
                                <p style="font-size: 16px; margin-bottom: 20px;">You haven't applied for any opportunities yet.</p>
                                <a href="dashboard.jsp" class="btn-student" style="padding: 10px 25px;">Browse Opportunities</a>
                            </td>
                        </tr>
                    <% } else { 
                        int count = 1;
                        for (Application app : applications) { 
                    %>
                        <tr>
                            <td><%= count++ %></td>
                            <td><strong><%= app.getOpportunityTitle() %></strong></td>
                            <td><%= app.getCompanyName() %></td>
                            <td><%= app.getApplicationDate() %></td>
                            <td>
                                <% 
                                    String status = app.getStatus();
                                    String bgColor = "#e2e8f0";
                                    String textColor = "#4a5568";
                                    
                                    if ("Applied".equals(status)) {
                                        bgColor = "#e2e8f0";
                                        textColor = "#4a5568";
                                    } else if ("Shortlisted".equals(status)) {
                                        bgColor = "#c6f6d5";
                                        textColor = "#22543d";
                                    } else if ("Selected".equals(status)) {
                                        bgColor = "#9ae6b4";
                                        textColor = "#22543d";
                                    } else if ("Rejected".equals(status)) {
                                        bgColor = "#fed7d7";
                                        textColor = "#742a2a";
                                    }
                                %>
                                <span style="background: <%= bgColor %>; color: <%= textColor %>; padding: 5px 15px; border-radius: 20px; display: inline-block; font-weight: 500;">
                                    <%= status %>
                                </span>
                            </td>
                        </tr>
                    <% } 
                    } %>
                </tbody>
            </table>
        </div>
        
        <div style="text-align: center; margin-top: 20px;">
            <a href="dashboard.jsp" class="btn-outline">← Back to Dashboard</a>
        </div>
    </div>
</body>
</html>