<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.placement.dao.CompanyDAO" %>
<%@ page import="com.placement.dao.OpportunityDAO" %>
<%@ page import="com.placement.model.Company" %>
<%@ page import="com.placement.model.Opportunity" %>
<%@ page import="java.util.List" %>
<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    String idParam = request.getParameter("id");
    if (idParam == null) {
        response.sendRedirect("companies.jsp");
        return;
    }
    
    int companyId = Integer.parseInt(idParam);
    CompanyDAO companyDAO = new CompanyDAO();
    OpportunityDAO oppDAO = new OpportunityDAO();
    
    Company company = companyDAO.getCompanyById(companyId);
    if (company == null) {
        response.sendRedirect("companies.jsp");
        return;
    }
    
    List<Opportunity> opportunities = oppDAO.getOpportunitiesByCompany(companyId);
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>View Company - Placement System</title>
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
        <h1>Company Details</h1>
        
        <div style="display: flex; gap: 20px; margin-bottom: 20px;">
            <a href="companies.jsp" class="btn-outline">← Back to Companies</a>
            <a href="edit-company.jsp?id=<%= company.getCompanyId() %>" class="btn-student">Edit Company</a>
        </div>
        
        <div class="form-container" style="max-width: 600px;">
            <h2><%= company.getCompanyName() %></h2>
            
            <table style="width: 100%;">
                <tr>
                    <td><strong>Company ID:</strong></td>
                    <td><%= company.getCompanyId() %></td>
                </tr>
                <tr>
                    <td><strong>Email:</strong></td>
                    <td><%= company.getEmail() %></td>
                </tr>
                <tr>
                    <td><strong>Location:</strong></td>
                    <td><%= company.getLocation() != null ? company.getLocation() : "N/A" %></td>
                </tr>
                <tr>
                    <td><strong>Contact Person:</strong></td>
                    <td><%= company.getContactPerson() != null ? company.getContactPerson() : "N/A" %></td>
                </tr>
                <tr>
                    <td><strong>Contact Number:</strong></td>
                    <td><%= company.getContactNo() != null ? company.getContactNo() : "N/A" %></td>
                </tr>
                <tr>
                    <td><strong>Status:</strong></td>
                    <td>
                        <span style="background: <%= company.getStatus().equals("approved") ? "#c6f6d5" : 
                                                      company.getStatus().equals("pending") ? "#fed7d7" : "#e2e8f0" %>; 
                                     padding: 3px 10px; border-radius: 15px;">
                            <%= company.getStatus() %>
                        </span>
                    </td>
                </tr>
                <tr>
                    <td><strong>Member Since:</strong></td>
                    <td><%= company.getCreatedAt() != null ? company.getCreatedAt() : "N/A" %></td>
                </tr>
                <tr>
                    <td><strong>Company Profile:</strong></td>
                    <td><%= company.getProfile() != null ? company.getProfile() : "No profile provided" %></td>
                </tr>
            </table>
            
            <div style="margin-top: 30px;">
                <h3>Posted Opportunities (<%= opportunities.size() %>)</h3>
                <% if (opportunities.isEmpty()) { %>
                    <p>No opportunities posted yet.</p>
                <% } else { %>
                    <table>
                        <thead>
                            <tr>
                                <th>Title</th>
                                <th>Type</th>
                                <th>Last Date</th>
                                <th>Status</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% for (Opportunity opp : opportunities) { %>
                                <tr>
                                    <td><%= opp.getTitle() %></td>
                                    <td><%= opp.getType() %></td>
                                    <td><%= opp.getLastDate() %></td>
                                    <td>
                                        <span style="background: <%= opp.getStatus().equals("Open") ? "#c6f6d5" : "#fed7d7" %>; 
                                                     padding: 3px 10px; border-radius: 15px;">
                                            <%= opp.getStatus() %>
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