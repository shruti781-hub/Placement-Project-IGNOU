<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.placement.dao.CompanyDAO" %>
<%@ page import="com.placement.model.Company" %>
<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    String idParam = request.getParameter("id");
    if (idParam == null) {
        response.sendRedirect("companies.jsp");
        return;
    }
    
    int companyId = Integer.parseInt(idParam);
    CompanyDAO companyDAO = new CompanyDAO();
    Company company = companyDAO.getCompanyById(companyId);
    
    if (company == null) {
        response.sendRedirect("companies.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Company - Placement System</title>
    <link rel="stylesheet" href="../css/style.css">
</head>
<body>
    <div class="navbar">
        <div class="container">
            <h2>👨‍💼 Admin Panel</h2>
            <div class="nav-links">
                <a href="dashboard.jsp">Dashboard</a>
                <a href="students.jsp">Students</a>
                <a href="companies.jsp">Companies</a>
                <a href="applications.jsp">Applications</a>
                <a href="reports.jsp">Reports</a>
                <a href="../logout">Logout</a>
            </div>
        </div>
    </div>
    
    <div class="container">
        <h1>Edit Company</h1>
        
        <div style="margin-bottom: 20px;">
            <a href="companies.jsp" class="btn-outline">← Back to Companies</a>
        </div>
        
        <div class="form-container" style="max-width: 600px;">
            <% if (request.getParameter("error") != null) { %>
                <div class="alert alert-error">Error updating company. Please try again.</div>
            <% } %>
            
            <form action="update-company" method="post">
                <input type="hidden" name="companyId" value="<%= company.getCompanyId() %>">
                
                <div class="form-group">
                    <label for="companyName">Company Name</label>
                    <input type="text" id="companyName" name="companyName" value="<%= company.getCompanyName() %>" required>
                </div>
                
                <div class="form-group">
                    <label for="email">Email</label>
                    <input type="email" id="email" name="email" value="<%= company.getEmail() %>" readonly 
                           style="background: #f7fafc;">
                    <small style="color: #666;">Email cannot be changed</small>
                </div>
                
                <div class="form-group">
                    <label for="location">Location</label>
                    <input type="text" id="location" name="location" value="<%= company.getLocation() != null ? company.getLocation() : "" %>" required>
                </div>
                
                <div class="form-group">
                    <label for="contactPerson">Contact Person</label>
                    <input type="text" id="contactPerson" name="contactPerson" value="<%= company.getContactPerson() != null ? company.getContactPerson() : "" %>" required>
                </div>
                
                <div class="form-group">
                    <label for="contactNo">Contact Number</label>
                    <input type="text" id="contactNo" name="contactNo" value="<%= company.getContactNo() != null ? company.getContactNo() : "" %>" required>
                </div>
                
                <div class="form-group">
                    <label for="profile">Company Profile</label>
                    <textarea id="profile" name="profile" rows="4" required><%= company.getProfile() != null ? company.getProfile() : "" %></textarea>
                </div>
                
                <div class="form-group">
                    <label for="status">Status</label>
                    <select id="status" name="status" required>
                        <option value="pending" <%= "pending".equals(company.getStatus()) ? "selected" : "" %>>Pending</option>
                        <option value="approved" <%= "approved".equals(company.getStatus()) ? "selected" : "" %>>Approved</option>
                        <option value="rejected" <%= "rejected".equals(company.getStatus()) ? "selected" : "" %>>Rejected</option>
                    </select>
                </div>
                
                <button type="submit" class="btn-submit">Update Company</button>
            </form>
        </div>
    </div>
</body>
</html>