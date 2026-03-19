<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.placement.dao.StudentDAO" %>
<%@ page import="com.placement.dao.ApplicationDAO" %>
<%@ page import="com.placement.model.Student" %>
<%@ page import="com.placement.model.Application" %>
<%@ page import="java.util.List" %>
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
    ApplicationDAO appDAO = new ApplicationDAO();
    
    Student student = studentDAO.getStudentById(studentId);
    if (student == null) {
        response.sendRedirect("students.jsp");
        return;
    }
    
    List<Application> applications = appDAO.getApplicationsByStudent(studentId);
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>View Student - Placement System</title>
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
        <h1>Student Details</h1>
        
        <div style="display: flex; gap: 20px; margin-bottom: 20px;">
            <a href="students.jsp" class="btn-outline">← Back to Students</a>
            <a href="edit-student.jsp?id=<%= student.getStudentId() %>" class="btn-student">Edit Student</a>
        </div>
        
        <div class="form-container" style="max-width: 600px;">
            <h2><%= student.getName() %></h2>
            
            <table style="width: 100%;">
                <tr>
                    <td><strong>Student ID:</strong></td>
                    <td><%= student.getStudentId() %></td>
                </tr>
                <tr>
                    <td><strong>Email:</strong></td>
                    <td><%= student.getEmail() %></td>
                </tr>
                <tr>
                    <td><strong>Course:</strong></td>
                    <td><%= student.getCourse() %></td>
                </tr>
                <tr>
                    <td><strong>Year:</strong></td>
                    <td><%= student.getYear() %></td>
                </tr>
                <tr>
                    <td><strong>Department:</strong></td>
                    <td><%= student.getDepartment() %></td>
                </tr>
                <tr>
                    <td><strong>Phone:</strong></td>
                    <td><%= student.getPhone() != null ? student.getPhone() : "N/A" %></td>
                </tr>
                <tr>
                    <td><strong>Address:</strong></td>
                    <td><%= student.getAddress() != null ? student.getAddress() : "N/A" %></td>
                </tr>
                <tr>
                    <td><strong>Status:</strong></td>
                    <td>
                        <span style="background: <%= student.getStatus().equals("approved") ? "#c6f6d5" : 
                                                      student.getStatus().equals("pending") ? "#fed7d7" : "#e2e8f0" %>; 
                                     padding: 3px 10px; border-radius: 15px;">
                            <%= student.getStatus() %>
                        </span>
                    </td>
                </tr>
                <tr>
                    <td><strong>Member Since:</strong></td>
                    <td><%= student.getCreatedAt() != null ? student.getCreatedAt() : "N/A" %></td>
                </tr>
            </table>
            
            <div style="margin-top: 30px;">
                <h3>Applications (<%= applications.size() %>)</h3>
                <% if (applications.isEmpty()) { %>
                    <p>No applications yet.</p>
                <% } else { %>
                    <table>
                        <thead>
                            <tr>
                                <th>Opportunity</th>
                                <th>Company</th>
                                <th>Applied Date</th>
                                <th>Status</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% for (Application app : applications) { %>
                                <tr>
                                    <td><%= app.getOpportunityTitle() %></td>
                                    <td><%= app.getCompanyName() %></td>
                                    <td><%= app.getApplicationDate() %></td>
                                    <td>
                                        <span style="background: <%= app.getStatus().equals("Applied") ? "#e2e8f0" : 
                                                                      app.getStatus().equals("Shortlisted") ? "#c6f6d5" : 
                                                                      app.getStatus().equals("Selected") ? "#9ae6b4" : "#fed7d7" %>; 
                                                     padding: 3px 10px; border-radius: 15px;">
                                            <%= app.getStatus() %>
                                        </span>
                                    </td>
                                </tr>
                            <% } %>
                        </tbody>
                    </table>
                <% } %>
            </div>
        </div>
    </div>
</body>
</html>