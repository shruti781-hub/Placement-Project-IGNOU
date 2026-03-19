<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.placement.dao.CompanyDAO" %>
<%@ page import="com.placement.model.Company" %>
<%@ page import="java.util.List" %>
<%
    // Check if admin is logged in
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    CompanyDAO companyDAO = new CompanyDAO();
    List<Company> companies = companyDAO.getAllCompanies();
    int pendingCount = companyDAO.getPendingCompaniesCount();
    int approvedCount = companyDAO.getApprovedCompaniesCount();
    int totalCount = companies.size();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Manage Companies - Placement System</title>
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
        .approve-btn { background: #48bb78; color: white; }
        .reject-btn { background: #f56565; color: white; }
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
                <a href="students.jsp">Students</a>
                <a href="companies.jsp" style="font-weight: bold; color: #667eea;">Companies</a>
                <a href="applications.jsp">Applications</a>
                <a href="reports.jsp">Reports</a>
                <a href="../logout">Logout</a>
            </div>
        </div>
    </div>
    
    <div class="container">
        <h1>🏢 Manage Companies</h1>
        
        <% if (request.getParameter("approved") != null) { %>
            <div class="alert alert-success">Company approved successfully!</div>
        <% } %>
        <% if (request.getParameter("rejected") != null) { %>
            <div class="alert alert-info">Company rejected successfully!</div>
        <% } %>
        <% if (request.getParameter("deleted") != null) { %>
            <div class="alert alert-success">Company deleted successfully!</div>
        <% } %>
        <% if (request.getParameter("updated") != null) { %>
            <div class="alert alert-success">Company updated successfully!</div>
        <% } %>
        <% if (request.getParameter("error") != null) { %>
            <div class="alert alert-error">Error: <%= request.getParameter("error") %></div>
        <% } %>
        
        <!-- Statistics Cards -->
        <div class="stats-container" style="grid-template-columns: repeat(3, 1fr);">
            <div class="stat-card">
                <h3>Total Companies</h3>
                <div class="stat-number"><%= totalCount %></div>
            </div>
            <div class="stat-card">
                <h3>Pending Approval</h3>
                <div class="stat-number" style="color: #f56565;"><%= pendingCount %></div>
            </div>
            <div class="stat-card">
                <h3>Approved</h3>
                <div class="stat-number" style="color: #48bb78;"><%= approvedCount %></div>
            </div>
        </div>
        
        <!-- Search Box -->
        <input type="text" id="searchInput" class="search-box" placeholder="🔍 Search by company name, email, location or contact person...">
        
        <!-- Filter Buttons -->
        <div class="filter-buttons">
            <button class="filter-btn active" onclick="filterCompanies('all')">All</button>
            <button class="filter-btn" onclick="filterCompanies('pending')">Pending</button>
            <button class="filter-btn" onclick="filterCompanies('approved')">Approved</button>
            <button class="filter-btn" onclick="filterCompanies('rejected')">Rejected</button>
        </div>
        
        <!-- Companies Table -->
        <div class="table-container">
            <table id="companiesTable">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Company Name</th>
                        <th>Email</th>
                        <th>Location</th>
                        <th>Contact Person</th>
                        <th>Phone</th>
                        <th>Status</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (Company c : companies) { %>
                        <tr data-status="<%= c.getStatus() %>">
                            <td><%= c.getCompanyId() %></td>
                            <td><strong><%= c.getCompanyName() %></strong></td>
                            <td><%= c.getEmail() %></td>
                            <td><%= c.getLocation() != null ? c.getLocation() : "N/A" %></td>
                            <td><%= c.getContactPerson() != null ? c.getContactPerson() : "N/A" %></td>
                            <td><%= c.getContactNo() != null ? c.getContactNo() : "N/A" %></td>
                            <td>
                                <span class="status-badge status-<%= c.getStatus() %>">
                                    <%= c.getStatus() %>
                                </span>
                            </td>
                            <td>
                                <a href="view-company.jsp?id=<%= c.getCompanyId() %>" class="action-btn view-btn">View</a>
                                
                                <% if ("pending".equals(c.getStatus())) { %>
                                    <a href="approve-company?id=<%= c.getCompanyId() %>" class="action-btn approve-btn" 
                                       onclick="return confirm('Approve this company?')">Approve</a>
                                    <a href="reject-company?id=<%= c.getCompanyId() %>" class="action-btn reject-btn" 
                                       onclick="return confirm('Reject this company?')">Reject</a>
                                <% } %>
                                
                                <a href="edit-company.jsp?id=<%= c.getCompanyId() %>" class="action-btn edit-btn">Edit</a>
                                <a href="delete-company?id=<%= c.getCompanyId() %>" class="action-btn delete-btn" 
   onclick="return confirm('⚠️ Are you sure you want to delete this company?\n\nThis will also delete:\n- All opportunities posted by this company\n- All applications for those opportunities\n\nThis action cannot be undone!')">Delete</a>
                            </td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
            
            <% if (companies.isEmpty()) { %>
                <p style="text-align: center; padding: 30px;">No companies found in the database.</p>
            <% } %>
        </div>
    </div>
    
    <script>
        // Filter companies by status
        function filterCompanies(status) {
            let rows = document.querySelectorAll('#companiesTable tbody tr');
            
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
            let rows = document.querySelectorAll('#companiesTable tbody tr');
            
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