<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.placement.dao.StudentDAO" %>
<%@ page import="com.placement.dao.CompanyDAO" %>
<%@ page import="com.placement.dao.OpportunityDAO" %>
<%@ page import="com.placement.dao.ApplicationDAO" %>
<%@ page import="com.placement.model.Student" %>
<%@ page import="com.placement.model.Company" %>
<%@ page import="java.util.List" %>
<%
    // Check if admin is logged in
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    StudentDAO studentDAO = new StudentDAO();
    CompanyDAO companyDAO = new CompanyDAO();
    OpportunityDAO oppDAO = new OpportunityDAO();
    ApplicationDAO appDAO = new ApplicationDAO();
    
    List<Student> pendingStudents = studentDAO.getPendingStudents();
    List<Company> pendingCompanies = companyDAO.getPendingCompanies();
    int totalStudents = studentDAO.getAllStudents().size();
    int totalCompanies = companyDAO.getAllCompanies().size();
    int totalOpportunities = oppDAO.getAllOpportunities().size();
    int totalApplications = appDAO.getAllApplications().size();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard - Placement System</title>
    <link rel="stylesheet" href="../css/style.css">
</head>
<body>
    <div class="navbar">
        <div class="container">
            <h2>👨‍💼 Admin Panel</h2>
            <div class="nav-links">
                <span>Welcome, Admin!</span>
                <a href="dashboard.jsp">Dashboard</a>
                <a href="students.jsp">Students</a>
                <a href="companies.jsp">Companies</a>
                <a href="reports.jsp">Reports</a>
                <a href="../logout">Logout</a>
            </div>
        </div>
    </div>
    
    <div class="container">
        <% if (request.getParameter("approved") != null) { %>
            <div class="alert alert-success">
                User approved successfully!
            </div>
        <% } %>
        
        <% if (request.getParameter("rejected") != null) { %>
            <div class="alert alert-info">
                User rejected successfully!
            </div>
        <% } %>
        
        <div class="stats-container">
            <div class="stat-card">
                <h3>Total Students</h3>
                <div class="stat-number"><%= totalStudents %></div>
            </div>
            <div class="stat-card">
                <h3>Total Companies</h3>
                <div class="stat-number"><%= totalCompanies %></div>
            </div>
            <div class="stat-card">
                <h3>Opportunities</h3>
                <div class="stat-number"><%= totalOpportunities %></div>
            </div>
            <div class="stat-card">
                <h3>Applications</h3>
                <div class="stat-number"><%= totalApplications %></div>
            </div>
        </div>
        
        <!-- Pending Students Section -->
        <h2>Pending Student Approvals (<%= pendingStudents.size() %>)</h2>
        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Course</th>
                        <th>Year</th>
                        <th>Department</th>
                        <th>Phone</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <% if (pendingStudents.isEmpty()) { %>
                        <tr>
                            <td colspan="7" style="text-align: center;">No pending student approvals</td>
                        </tr>
                    <% } else { %>
                        <% for (Student s : pendingStudents) { %>
                            <tr>
                                <td><%= s.getName() %></td>
                                <td><%= s.getEmail() %></td>
                                <td><%= s.getCourse() %></td>
                                <td><%= s.getYear() %></td>
                                <td><%= s.getDepartment() %></td>
                                <td><%= s.getPhone() %></td>
                                <td>
                                    <a href="approve-student?id=<%= s.getStudentId() %>" 
                                       class="btn-student" style="padding: 3px 8px;">Approve</a>
                                    <a href="reject-student?id=<%= s.getStudentId() %>" 
                                       class="btn-admin" style="padding: 3px 8px;">Reject</a>
                                </td>
                            </tr>
                        <% } %>
                    <% } %>
                </tbody>
            </table>
        </div>
        
        <!-- Pending Companies Section -->
        <h2>Pending Company Approvals (<%= pendingCompanies.size() %>)</h2>
        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th>Company Name</th>
                        <th>Email</th>
                        <th>Location</th>
                        <th>Contact Person</th>
                        <th>Phone</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <% if (pendingCompanies.isEmpty()) { %>
                        <tr>
                            <td colspan="6" style="text-align: center;">No pending company approvals</td>
                        </tr>
                    <% } else { %>
                        <% for (Company c : pendingCompanies) { %>
                            <tr>
                                <td><%= c.getCompanyName() %></td>
                                <td><%= c.getEmail() %></td>
                                <td><%= c.getLocation() %></td>
                                <td><%= c.getContactPerson() %></td>
                                <td><%= c.getContactNo() %></td>
                                <td>
                                    <a href="approve-company?id=<%= c.getCompanyId() %>" 
                                       class="btn-student" style="padding: 3px 8px;">Approve</a>
                                    <a href="reject-company?id=<%= c.getCompanyId() %>" 
                                       class="btn-admin" style="padding: 3px 8px;">Reject</a>
                                </td>
                            </tr>
                        <% } %>
                    <% } %>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>