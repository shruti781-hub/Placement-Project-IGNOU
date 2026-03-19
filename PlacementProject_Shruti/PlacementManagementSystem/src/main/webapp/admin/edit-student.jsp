<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.placement.dao.StudentDAO" %>
<%@ page import="com.placement.model.Student" %>
<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    String idParam = request.getParameter("id");
    if (idParam == null) {
        response.sendRedirect("students.jsp");
        return;
    }
    
    int studentId = Integer.parseInt(idParam);
    StudentDAO studentDAO = new StudentDAO();
    Student student = studentDAO.getStudentById(studentId);
    
    if (student == null) {
        response.sendRedirect("students.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Student - Placement System</title>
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
        <h1>Edit Student</h1>
        
        <div style="margin-bottom: 20px;">
            <a href="students.jsp" class="btn-outline">← Back to Students</a>
        </div>
        
        <div class="form-container" style="max-width: 600px;">
            <% if (request.getParameter("error") != null) { %>
                <div class="alert alert-error">Error updating student. Please try again.</div>
            <% } %>
            
            <form action="update-student" method="post">
                <input type="hidden" name="studentId" value="<%= student.getStudentId() %>">
                
                <div class="form-group">
                    <label for="name">Full Name</label>
                    <input type="text" id="name" name="name" value="<%= student.getName() %>" required>
                </div>
                
                <div class="form-group">
                    <label for="email">Email</label>
                    <input type="email" id="email" name="email" value="<%= student.getEmail() %>" readonly 
                           style="background: #f7fafc;">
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
                
                <div class="form-group">
                    <label for="status">Status</label>
                    <select id="status" name="status" required>
                        <option value="pending" <%= "pending".equals(student.getStatus()) ? "selected" : "" %>>Pending</option>
                        <option value="approved" <%= "approved".equals(student.getStatus()) ? "selected" : "" %>>Approved</option>
                        <option value="rejected" <%= "rejected".equals(student.getStatus()) ? "selected" : "" %>>Rejected</option>
                    </select>
                </div>
                
                <button type="submit" class="btn-submit">Update Student</button>
            </form>
        </div>
    </div>
</body>
</html>