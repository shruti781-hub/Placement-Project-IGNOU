<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Login - Placement System</title>
    <link rel="stylesheet" href="../css/style.css">
</head>
<body>
    <div class="container">
        <header>
            <h1>👨‍💼 Admin Login</h1>
            <p>Access the administration dashboard</p>
        </header>
        
        <div class="form-container">
            <% if (request.getAttribute("error") != null) { %>
                <div class="alert alert-error">
                    <%= request.getAttribute("error") %>
                </div>
            <% } %>
            
            <form action="login" method="post">
                <div class="form-group">
                    <label for="username">Username</label>
                    <input type="text" id="username" name="username" required 
                           placeholder="Enter admin username">
                </div>
                
                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" required 
                           placeholder="Enter admin password">
                </div>
                
                <button type="submit" class="btn-submit">Login</button>
            </form>
            
            <p style="text-align: center; margin-top: 20px;">
                <a href="../index.jsp">← Back to Home</a>
            </p>
        </div>
        
        <footer>
            <p>&copy; 2026 Placement & Internship Management System</p>
        </footer>
    </div>
</body>
</html>