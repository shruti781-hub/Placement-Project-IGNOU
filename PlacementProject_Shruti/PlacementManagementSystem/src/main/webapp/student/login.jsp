<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Login - Placement System</title>
    <link rel="stylesheet" href="../css/style.css">
</head>
<body>
    <div class="container">
        <header>
            <h1>🎓 Student Login</h1>
            <p>Access your placement dashboard</p>
        </header>
        
        <div class="form-container">
            <%-- Display error message if any --%>
            <% if (request.getAttribute("error") != null) { %>
                <div class="alert alert-error">
                    <%= request.getAttribute("error") %>
                </div>
            <% } %>
            
            <%-- Display success message if any --%>
            <% if (request.getParameter("registered") != null) { %>
                <div class="alert alert-success">
                    Registration successful! Please login with your credentials.
                </div>
            <% } %>
            
            <%-- Display logout message --%>
            <% if (request.getParameter("logout") != null) { %>
                <div class="alert alert-info">
                    You have been logged out successfully.
                </div>
            <% } %>
            
            <form action="login" method="post">
                <div class="form-group">
                    <label for="email">Email Address</label>
                    <input type="email" id="email" name="email" required 
                           placeholder="Enter your email">
                </div>
                
                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" required 
                           placeholder="Enter your password">
                </div>
                
                <button type="submit" class="btn-submit">Login</button>
            </form>
            
            <p style="text-align: center; margin-top: 20px;">
                Don't have an account? <a href="register.jsp">Register here</a>
            </p>
            <p style="text-align: center;">
                <a href="../index.jsp">← Back to Home</a>
            </p>
        </div>
        
        <footer>
            <p>&copy; 2026 Placement & Internship Management System</p>
        </footer>
    </div>
</body>
</html>