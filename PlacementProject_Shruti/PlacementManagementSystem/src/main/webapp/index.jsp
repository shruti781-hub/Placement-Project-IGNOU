<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Placement & Internship Management System</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="container">
        <header>
            <h1>🎓 Placement & Internship Management System</h1>
            <p>Bridging Students and Companies</p>
        </header>
        
        <div class="main-content">
            <div class="card-container">
                <!-- Student Card -->
                <div class="card">
                    <h2>Student</h2>
                    <p>Login to view and apply for placements and internships</p>
                    <a href="student/login.jsp" class="btn btn-student">Student Login</a>
                    <a href="student/register.jsp" class="btn btn-outline">New Student? Register</a>
                </div>
                
                <!-- Company Card -->
                <div class="card">
                    <h2>Company</h2>
                    <p>Post opportunities and manage applications</p>
                    <a href="company/login.jsp" class="btn btn-company">Company Login</a>
                    <a href="company/register.jsp" class="btn btn-outline">New Company? Register</a>
                </div>
                
                <!-- Admin Card -->
                <div class="card">
                    <h2>Administrator</h2>
                    <p>Manage students, companies, and view reports</p>
                    <a href="admin/login.jsp" class="btn btn-admin">Admin Login</a>
                </div>
            </div>
        </div>
        
        <footer>
            <p>&copy; 2026 Placement & Internship Management System</p>
        </footer>
    </div>
</body>
</html>