<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.placement.model.Company" %>
<%
    Company company = (Company) session.getAttribute("company");
    if (company == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Company Profile - Placement System</title>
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
        <div class="form-container">
            <h2>Company Profile</h2>
            
            <% if (request.getParameter("updated") != null) { %>
                <div class="alert alert-success">
                    Profile updated successfully!
                </div>
            <% } %>
            
            <form action="update-profile" method="post">
                <div class="form-group">
                    <label>Company Name</label>
                    <input type="text" value="<%= company.getCompanyName() %>" readonly 
                           style="background: #f7fafc;">
                </div>
                
                <div class="form-group">
                    <label>Email Address</label>
                    <input type="email" value="<%= company.getEmail() %>" readonly 
                           style="background: #f7fafc;">
                </div>
                
                <div class="form-group">
                    <label for="location">Location</label>
                    <input type="text" id="location" name="location" 
                           value="<%= company.getLocation() != null ? company.getLocation() : "" %>" required>
                </div>
                
                <div class="form-group">
                    <label for="contactPerson">Contact Person</label>
                    <input type="text" id="contactPerson" name="contactPerson" 
                           value="<%= company.getContactPerson() != null ? company.getContactPerson() : "" %>" required>
                </div>
                
                <div class="form-group">
                    <label for="contactNo">Contact Number</label>
                    <input type="tel" id="contactNo" name="contactNo" 
                           value="<%= company.getContactNo() != null ? company.getContactNo() : "" %>" required>
                </div>
                
                <div class="form-group">
                    <label for="profile">Company Profile</label>
                    <textarea id="profile" name="profile" rows="4" required><%= company.getProfile() != null ? company.getProfile() : "" %></textarea>
                </div>
                
                <button type="submit" class="btn-submit">Update Profile</button>
            </form>
            
            <div style="margin-top: 30px; padding-top: 20px; border-top: 1px solid #ddd;">
                <h3>Account Information</h3>
                <p><strong>Status:</strong> 
                    <span style="color: <%= company.getStatus().equals("approved") ? "green" : "orange" %>;">
                        <%= company.getStatus() %>
                    </span>
                </p>
                <p><strong>Member Since:</strong> <%= company.getCreatedAt() != null ? company.getCreatedAt() : "N/A" %></p>
            </div>
        </div>
    </div>
</body>
</html>