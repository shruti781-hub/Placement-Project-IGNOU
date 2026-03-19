<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.placement.model.Student" %>
<%
    Student student = (Student) session.getAttribute("student");
    if (student == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Profile - Placement System</title>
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
        <div class="form-container">
            <h2>My Profile</h2>
            
            <% if (request.getParameter("updated") != null) { %>
                <div class="alert alert-success">
                    Profile updated successfully!
                </div>
            <% } %>
            
            <form action="update-profile" method="post">
                <div class="form-group">
                    <label for="name">Full Name</label>
                    <input type="text" id="name" name="name" value="<%= student.getName() != null ? student.getName() : "" %>" required>
                </div>
                
                <div class="form-group">
                    <label>Email</label>
                    <input type="email" value="<%= student.getEmail() != null ? student.getEmail() : "" %>" readonly style="background: #f7fafc;">
                    <small style="color: #666;">Email cannot be changed</small>
                </div>
                
                <div class="form-group">
                    <label for="course">Course</label>
                    <select id="course" name="course" required>
                        <option value="BCA" <%= "BCA".equals(student.getCourse()) ? "selected" : "" %>>BCA</option>
                        <option value="MCA" <%= "MCA".equals(student.getCourse()) ? "selected" : "" %>>MCA</option>
                        <option value="B.Tech" <%= "B.Tech".equals(student.getCourse()) ? "selected" : "" %>>B.Tech</option>
                        <option value="M.Tech" <%= "M.Tech".equals(student.getCourse()) ? "selected" : "" %>>M.Tech</option>
                        <option value="B.Sc" <%= "B.Sc".equals(student.getCourse()) ? "selected" : "" %>>B.Sc</option>
                        <option value="M.Sc" <%= "M.Sc".equals(student.getCourse()) ? "selected" : "" %>>M.Sc</option>
                    </select>
                </div>
                
                <div class="form-group">
                    <label for="year">Year of Study</label>
                    <select id="year" name="year" required>
                        <option value="1" <%= student.getYear() == 1 ? "selected" : "" %>>1st Year</option>
                        <option value="2" <%= student.getYear() == 2 ? "selected" : "" %>>2nd Year</option>
                        <option value="3" <%= student.getYear() == 3 ? "selected" : "" %>>3rd Year</option>
                        <option value="4" <%= student.getYear() == 4 ? "selected" : "" %>>4th Year</option>
                    </select>
                </div>
                
                <div class="form-group">
                    <label for="department">Department</label>
                    <input type="text" id="department" name="department" value="<%= student.getDepartment() != null ? student.getDepartment() : "" %>" required>
                </div>
                
                <div class="form-group">
                    <label for="phone">Phone Number</label>
                    <input type="tel" id="phone" name="phone" value="<%= student.getPhone() != null ? student.getPhone() : "" %>" required>
                </div>
                
                <div class="form-group">
                    <label for="address">Address</label>
                    <textarea id="address" name="address" rows="3" required><%= student.getAddress() != null ? student.getAddress() : "" %></textarea>
                </div>
                
                <button type="submit" class="btn-submit">Update Profile</button>
            </form>
            
            <div style="margin-top: 30px; padding-top: 20px; border-top: 1px solid #ddd;">
                <h3>Account Information</h3>
                <p><strong>Account Status:</strong> 
                    <span style="color: <%= student.getStatus().equals("approved") ? "green" : "orange" %>;">
                        <%= student.getStatus() %>
                    </span>
                </p>
                <p><strong>Member Since:</strong> <%= student.getCreatedAt() != null ? student.getCreatedAt() : "N/A" %></p>
            </div>
        </div>
    </div>
</body>
</html>