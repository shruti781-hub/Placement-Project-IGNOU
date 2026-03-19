<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.placement.dao.ApplicationDAO" %>
<%@ page import="com.placement.dao.CompanyDAO" %>
<%@ page import="com.placement.dao.StudentDAO" %>
<%@ page import="com.placement.model.Application" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>
<%
    // Check if admin is logged in
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    ApplicationDAO appDAO = new ApplicationDAO();
    CompanyDAO companyDAO = new CompanyDAO();
    StudentDAO studentDAO = new StudentDAO();
    
    List<Application> applications = appDAO.getAllApplications();
    
    // Get statistics
    int totalApplications = applications.size();
    int appliedCount = 0;
    int shortlistedCount = 0;
    int selectedCount = 0;
    int rejectedCount = 0;
    
    for (Application app : applications) {
        switch(app.getStatus()) {
            case "Applied": appliedCount++; break;
            case "Shortlisted": shortlistedCount++; break;
            case "Selected": selectedCount++; break;
            case "Rejected": rejectedCount++; break;
        }
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Applications Overview - Placement System</title>
    <link rel="stylesheet" href="../css/style.css">
    <style>
        .filter-section {
            background: white;
            padding: 20px;
            border-radius: 10px;
            margin-bottom: 20px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        .filter-row {
            display: flex;
            gap: 15px;
            flex-wrap: wrap;
            align-items: flex-end;
        }
        .filter-group {
            flex: 1;
            min-width: 200px;
        }
        .filter-group label {
            display: block;
            margin-bottom: 5px;
            font-weight: 500;
            color: #4a5568;
        }
        .filter-group select, .filter-group input {
            width: 100%;
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 5px;
        }
        .apply-filter-btn {
            background: #667eea;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 5px;
            cursor: pointer;
            font-weight: 500;
            height: 38px;
        }
        .apply-filter-btn:hover {
            background: #5a67d8;
        }
        .reset-filter-btn {
            background: #718096;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 5px;
            cursor: pointer;
            font-weight: 500;
            text-decoration: none;
            display: inline-block;
            height: 38px;
            line-height: 38px;
        }
        .status-badge {
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 500;
            display: inline-block;
        }
        .status-applied { background: #e2e8f0; color: #4a5568; }
        .status-shortlisted { background: #c6f6d5; color: #22543d; }
        .status-selected { background: #9ae6b4; color: #22543d; }
        .status-rejected { background: #fed7d7; color: #742a2a; }
        .stat-card-small {
            background: white;
            padding: 15px;
            border-radius: 8px;
            text-align: center;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        .stat-value {
            font-size: 24px;
            font-weight: bold;
            margin-top: 5px;
        }
    </style>
</head>
<body>
    <div class="navbar">
        <div class="container">
            <h2>👨‍💼 Admin Panel</h2>
            <div class="nav-links">
                <span>Welcome, Admin!</span>
                <a href="dashboard.jsp">Dashboard</a>
                <a href="students.jsp">Students</a>
                <a href="companies.jsp">Companies</a>
                <a href="applications.jsp" style="font-weight: bold; color: #667eea;">Applications</a>
                <a href="reports.jsp">Reports</a>
                <a href="../logout">Logout</a>
            </div>
        </div>
    </div>
    
    <div class="container">
        <h1>📋 All Applications Overview</h1>
        
        <!-- Statistics Cards -->
        <div style="display: grid; grid-template-columns: repeat(5, 1fr); gap: 15px; margin-bottom: 30px;">
            <div class="stat-card-small">
                <div style="color: #4a5568;">Total</div>
                <div class="stat-value" style="color: #667eea;"><%= totalApplications %></div>
            </div>
            <div class="stat-card-small">
                <div style="color: #4a5568;">Applied</div>
                <div class="stat-value" style="color: #718096;"><%= appliedCount %></div>
            </div>
            <div class="stat-card-small">
                <div style="color: #4a5568;">Shortlisted</div>
                <div class="stat-value" style="color: #48bb78;"><%= shortlistedCount %></div>
            </div>
            <div class="stat-card-small">
                <div style="color: #4a5568;">Selected</div>
                <div class="stat-value" style="color: #38a169;"><%= selectedCount %></div>
            </div>
            <div class="stat-card-small">
                <div style="color: #4a5568;">Rejected</div>
                <div class="stat-value" style="color: #f56565;"><%= rejectedCount %></div>
            </div>
        </div>
        
        <!-- Filter Section -->
        <div class="filter-section">
            <h3 style="margin-top: 0; margin-bottom: 15px;">🔍 Filter Applications</h3>
            <form action="applications.jsp" method="get" class="filter-row">
                <div class="filter-group">
                    <label>Status</label>
                    <select name="status">
                        <option value="">All Status</option>
                        <option value="Applied" <%= "Applied".equals(request.getParameter("status")) ? "selected" : "" %>>Applied</option>
                        <option value="Shortlisted" <%= "Shortlisted".equals(request.getParameter("status")) ? "selected" : "" %>>Shortlisted</option>
                        <option value="Selected" <%= "Selected".equals(request.getParameter("status")) ? "selected" : "" %>>Selected</option>
                        <option value="Rejected" <%= "Rejected".equals(request.getParameter("status")) ? "selected" : "" %>>Rejected</option>
                    </select>
                </div>
                
                <div class="filter-group">
                    <label>Company</label>
                    <select name="company">
                        <option value="">All Companies</option>
                        <% for (com.placement.model.Company c : companyDAO.getAllCompanies()) { %>
                            <option value="<%= c.getCompanyName() %>" <%= c.getCompanyName().equals(request.getParameter("company")) ? "selected" : "" %>>
                                <%= c.getCompanyName() %>
                            </option>
                        <% } %>
                    </select>
                </div>
                
                <div class="filter-group">
                    <label>Student Name</label>
                    <input type="text" name="student" placeholder="Enter student name" value="<%= request.getParameter("student") != null ? request.getParameter("student") : "" %>">
                </div>
                
                <div>
                    <button type="submit" class="apply-filter-btn">Apply Filters</button>
                    <a href="applications.jsp" class="reset-filter-btn">Reset</a>
                </div>
            </form>
        </div>
        
        <!-- Applications Table -->
        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Student</th>
                        <th>Opportunity</th>
                        <th>Company</th>
                        <th>Applied Date</th>
                        <th>Status</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        boolean hasFilters = request.getParameter("status") != null && !request.getParameter("status").isEmpty() ||
                                            request.getParameter("company") != null && !request.getParameter("company").isEmpty() ||
                                            request.getParameter("student") != null && !request.getParameter("student").isEmpty();
                        
                        int displayCount = 0;
                        for (Application app : applications) {
                            boolean show = true;
                            
                            // Apply filters
                            if (hasFilters) {
                                if (request.getParameter("status") != null && !request.getParameter("status").isEmpty()) {
                                    if (!app.getStatus().equals(request.getParameter("status"))) show = false;
                                }
                                if (show && request.getParameter("company") != null && !request.getParameter("company").isEmpty()) {
                                    if (!app.getCompanyName().equals(request.getParameter("company"))) show = false;
                                }
                                if (show && request.getParameter("student") != null && !request.getParameter("student").isEmpty()) {
                                    if (!app.getStudentName().toLowerCase().contains(request.getParameter("student").toLowerCase())) show = false;
                                }
                            }
                            
                            if (show) {
                                displayCount++;
                    %>
                                <tr>
                                    <td><%= app.getApplicationId() %></td>
                                    <td><strong><%= app.getStudentName() %></strong></td>
                                    <td><%= app.getOpportunityTitle() %></td>
                                    <td><%= app.getCompanyName() %></td>
                                    <td><%= app.getApplicationDate() %></td>
                                    <td>
                                        <span class="status-badge status-<%= app.getStatus().toLowerCase() %>">
                                            <%= app.getStatus() %>
                                        </span>
                                    </td>
                                </tr>
                    <%
                            }
                        }
                        
                        if (displayCount == 0) {
                    %>
                        <tr>
                            <td colspan="6" style="text-align: center; padding: 40px;">
                                <p style="font-size: 16px; margin-bottom: 10px;">No applications found</p>
                                <% if (hasFilters) { %>
                                    <a href="applications.jsp" class="btn-outline">Clear Filters</a>
                                <% } %>
                            </td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
            
            <% if (displayCount > 0) { %>
                <p style="text-align: right; margin-top: 10px; color: #718096;">
                    Showing <%= displayCount %> of <%= totalApplications %> applications
                </p>
            <% } %>
        </div>
    </div>
</body>
</html>