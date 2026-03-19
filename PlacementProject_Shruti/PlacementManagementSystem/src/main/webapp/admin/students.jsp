<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.placement.dao.StudentDAO" %>
<%@ page import="com.placement.model.Student" %>
<%@ page import="java.util.List" %>
<%
    // Check if admin is logged in
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    StudentDAO studentDAO = new StudentDAO();
    List<Student> students = studentDAO.getAllStudents();
    int pendingCount = studentDAO.getPendingStudents().size();
    int approvedCount = studentDAO.getApprovedStudentsCount();
    int rejectedCount = studentDAO.getRejectedStudentsCount();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Manage Students - Placement System</title>
    <link rel="stylesheet" href="../css/style.css">
    <style>
        .filter-buttons {
            margin: 20px 0;
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
        }
        .filter-btn {
            padding: 8px 16px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-weight: 500;
        }
        .filter-btn.active {
            background: #667eea;
            color: white;
        }
        .status-badge {
            padding: 3px 10px;
            border-radius: 15px;
            font-size: 12px;
            font-weight: 500;
        }
        .status-pending { background: #fed7d7; color: #742a2a; }
        .status-approved { background: #c6f6d5; color: #22543d; }
        .status-rejected { background: #e2e8f0; color: #4a5568; }
        .action-btn {
            padding: 5px 10px;
            border-radius: 3px;
            text-decoration: none;
            margin: 0 2px;
            font-size: 12px;
        }
        .edit-btn { background: #4299e1; color: white; }
        .delete-btn { background: #f56565; color: white; }
        .view-btn { background: #48bb78; color: white; }
        .search-box {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 5px;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
    <div class="navbar">
        <div class="container">
            <h2>👨‍💼 Admin Panel</h2>
            <div class="nav-links">
                <span>Welcome, Admin!</span>
                <a href="dashboard.jsp">Dashboard</a>
                <a href="students.jsp" style="font-weight: bold; color: #667eea;">Students</a>
                <a href="companies.jsp">Companies</a>
                <a href="applications.jsp">Applications</a>
                <a href="reports.jsp">Reports</a>
                <a href="../logout">Logout</a>
            </div>
        </div>
    </div>
    
    <div class="container">
        <h1>📚 Manage Students</h1>
        
        <% if (request.getParameter("deleted") != null) { %>
            <div class="alert alert-success">Student deleted successfully!</div>
        <% } %>
        <% if (request.getParameter("updated") != null) { %>
            <div class="alert alert-success">Student updated successfully!</div>
        <% } %>
        <% if (request.getParameter("error") != null) { %>
            <div class="alert alert-error">Error: <%= request.getParameter("error") %></div>
        <% } %>
        
        <!-- Statistics Cards -->
        <div class="stats-container" style="grid-template-columns: repeat(4, 1fr);">
            <div class="stat-card">
                <h3>Total Students</h3>
                <div class="stat-number"><%= students.size() %></div>
            </div>
            <div class="stat-card">
                <h3>Pending</h3>
                <div class="stat-number" style="color: #f56565;"><%= pendingCount %></div>
            </div>
            <div class="stat-card">
                <h3>Approved</h3>
                <div class="stat-number" style="color: #48bb78;"><%= approvedCount %></div>
            </div>
            <div class="stat-card">
                <h3>Rejected</h3>
                <div class="stat-number" style="color: #718096;"><%= rejectedCount %></div>
            </div>
        </div>
        
        <!-- Search Box -->
        <input type="text" id="searchInput" class="search-box" placeholder="🔍 Search by name, email, course or department...">
        
        <!-- Filter Buttons -->
        <div class="filter-buttons">
            <button class="filter-btn active" onclick="filterStudents('all')">All</button>
            <button class="filter-btn" onclick="filterStudents('pending')">Pending</button>
            <button class="filter-btn" onclick="filterStudents('approved')">Approved</button>
            <button class="filter-btn" onclick="filterStudents('rejected')">Rejected</button>
        </div>
        
        <!-- Students Table -->
        <div class="table-container">
            <table id="studentsTable">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Course</th>
                        <th>Year</th>
                        <th>Department</th>
                        <th>Phone</th>
                        <th>Status</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (Student s : students) { %>
                        <tr data-status="<%= s.getStatus() %>">
                            <td><%= s.getStudentId() %></td>
                            <td><%= s.getName() %></td>
                            <td><%= s.getEmail() %></td>
                            <td><%= s.getCourse() %></td>
                            <td><%= s.getYear() %></td>
                            <td><%= s.getDepartment() %></td>
                            <td><%= s.getPhone() != null ? s.getPhone() : "N/A" %></td>
                            <td>
                                <span class="status-badge status-<%= s.getStatus() %>">
                                    <%= s.getStatus() %>
                                </span>
                            </td>
                            <td>
                                <a href="view-student.jsp?id=<%= s.getStudentId() %>" class="action-btn view-btn">View</a>
                                <a href="edit-student.jsp?id=<%= s.getStudentId() %>" class="action-btn edit-btn">Edit</a>
                                <a href="delete-student?id=<%= s.getStudentId() %>" class="action-btn delete-btn" 
                                   onclick="return confirm('Are you sure you want to delete this student?')">Delete</a>
                            </td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
            
            <% if (students.isEmpty()) { %>
                <p style="text-align: center; padding: 30px;">No students found in the database.</p>
            <% } %>
        </div>
    </div>
    
    <script>
        // Filter students by status
        function filterStudents(status) {
            let rows = document.querySelectorAll('#studentsTable tbody tr');
            
            // Update active button
            document.querySelectorAll('.filter-btn').forEach(btn => {
                btn.classList.remove('active');
            });
            event.target.classList.add('active');
            
            // Filter rows
            rows.forEach(row => {
                if (status === 'all' || row.getAttribute('data-status') === status) {
                    row.style.display = '';
                } else {
                    row.style.display = 'none';
                }
            });
        }
        
        // Search functionality
        document.getElementById('searchInput').addEventListener('keyup', function() {
            let searchText = this.value.toLowerCase();
            let rows = document.querySelectorAll('#studentsTable tbody tr');
            
            rows.forEach(row => {
                let text = row.textContent.toLowerCase();
                if (text.includes(searchText)) {
                    row.style.display = '';
                } else {
                    row.style.display = 'none';
                }
            });
        });
    </script>
</body>
</html>