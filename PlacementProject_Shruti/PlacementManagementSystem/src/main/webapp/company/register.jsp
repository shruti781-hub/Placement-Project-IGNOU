<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Company Registration - Placement System</title>
    <link rel="stylesheet" href="../css/style.css">
</head>
<body>
    <div class="container">
        <header>
            <h1>🏢 Company Registration</h1>
            <p>Register your company to post opportunities</p>
        </header>
        
        <div class="form-container">
            <% if (request.getAttribute("error") != null) { %>
                <div class="alert alert-error">
                    <%= request.getAttribute("error") %>
                </div>
            <% } %>
            
            <form action="register" method="post">
                <div class="form-group">
                    <label for="companyName">Company Name</label>
                    <input type="text" id="companyName" name="companyName" required 
                           placeholder="Enter company name">
                </div>
                
                <div class="form-group">
                    <label for="email">Email Address</label>
                    <input type="email" id="email" name="email" required 
                           placeholder="Enter company email">
                </div>
                
                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" required 
                           placeholder="Create a password">
                </div>
                
                <div class="form-group">
                    <label for="location">Location</label>
                    <input type="text" id="location" name="location" required 
                           placeholder="Company location">
                </div>
                
                <div class="form-group">
                    <label for="contactPerson">Contact Person</label>
                    <input type="text" id="contactPerson" name="contactPerson" required 
                           placeholder="HR/Contact person name">
                </div>
                
                <div class="form-group">
                    <label for="contactNo">Contact Number</label>
                    <input type="tel" id="contactNo" name="contactNo" required 
                           placeholder="Phone number">
                </div>
                
                <div class="form-group">
                    <label for="profile">Company Profile</label>
                    <textarea id="profile" name="profile" rows="4" required 
                              placeholder="Brief description of your company"></textarea>
                </div>
                
                <button type="submit" class="btn-submit">Register Company</button>
            </form>
            
            <p style="text-align: center; margin-top: 20px;">
                Already registered? <a href="login.jsp">Login here</a>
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