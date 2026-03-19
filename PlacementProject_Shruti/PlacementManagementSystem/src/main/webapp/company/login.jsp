<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Company Login - Placement System</title>
    <link rel="stylesheet" href="../css/style.css">
</head>
<body>
    <div class="container">
        <header>
            <h1>🏢 Company Login</h1>
            <p>Access your company dashboard</p>
        </header>
        
        <div class="form-container">
            <% if (request.getAttribute("error") != null) { %>
                <div class="alert alert-error">
                    <%= request.getAttribute("error") %>
                </div>
            <% } %>
            
            <% if (request.getParameter("registered") != null) { %>
                <div class="alert alert-success">
                    Registration successful! Please wait for admin approval.
                </div>
            <% } %>
            
            <form action="login" method="post">
                <div class="form-group">
                    <label for="email">Email Address</label>
                    <input type="email" id="email" name="email" required 
                           placeholder="Enter company email">
                </div>
                
                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" required 
                           placeholder="Enter password">
                </div>
                
                <button type="submit" class="btn-submit">Login</button>
            </form>
            
            <p style="text-align: center; margin-top: 20px;">
                New company? <a href="register.jsp">Register here</a>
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