<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.placement.model.Student" %>
<%@ page import="com.placement.dao.OpportunityDAO" %>
<%@ page import="com.placement.dao.ApplicationDAO" %>
<%@ page import="com.placement.model.Opportunity" %>
<%
    Student student = (Student) session.getAttribute("student");
    if (student == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    String oppIdParam = request.getParameter("opportunity_id");
    if (oppIdParam == null) {
        response.sendRedirect("dashboard.jsp");
        return;
    }
    
    int opportunityId = Integer.parseInt(oppIdParam);
    
    OpportunityDAO oppDAO = new OpportunityDAO();
    ApplicationDAO appDAO = new ApplicationDAO();
    
    Opportunity opportunity = oppDAO.getOpportunityById(opportunityId);
    
    if (opportunity == null) {
        response.sendRedirect("dashboard.jsp");
        return;
    }
    
    // Check if already applied
    boolean alreadyApplied = appDAO.hasApplied(student.getStudentId(), opportunityId);
    if (alreadyApplied) {
        response.sendRedirect("dashboard.jsp?error=already_applied");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Apply for Opportunity - Placement System</title>
    <link rel="stylesheet" href="../css/style.css">
</head>
<body>
    <div class="navbar">
        <div class="container">
            <h2>🎓 Placement System</h2>
            <div class="nav-links">
                <span>Welcome, <%= student.getName() %>!</span>
                <a href="dashboard.jsp">Dashboard</a>
                <a href="profile.jsp">Profile</a>
                <a href="my-applications.jsp">My Applications</a>
                <a href="../logout">Logout</a>
            </div>
        </div>
    </div>
    
    <div class="container">
        <div class="form-container" style="max-width: 600px;">
            <h2>Confirm Application</h2>
            
            <div style="background: #f7fafc; padding: 20px; border-radius: 10px; margin-bottom: 20px;">
                <h3 style="color: #2d3748; margin-bottom: 15px;"><%= opportunity.getTitle() %></h3>
                <p><strong>Company:</strong> <%= opportunity.getCompanyName() %></p>
                <p><strong>Type:</strong> <%= opportunity.getType() %></p>
                <p><strong>Eligibility:</strong> <%= opportunity.getEligibilityCriteria() %></p>
                <p><strong>Last Date:</strong> <%= opportunity.getLastDate() %></p>
                <p><strong>Description:</strong></p>
                <p style="background: white; padding: 15px; border-radius: 5px;"><%= opportunity.getDescription() %></p>
            </div>
            
            <div style="background: #e6f7ff; padding: 15px; border-radius: 5px; margin-bottom: 20px;">
                <p><strong>Your Details:</strong></p>
                <p>Name: <%= student.getName() %></p>
                <p>Course: <%= student.getCourse() %>, Year: <%= student.getYear() %></p>
                <p>Department: <%= student.getDepartment() %></p>
                <p>Email: <%= student.getEmail() %></p>
            </div>
            
            <form action="apply" method="post">
                <input type="hidden" name="opportunity_id" value="<%= opportunityId %>">
                
                <div style="display: flex; gap: 10px; justify-content: center;">
                    <button type="submit" class="btn-submit" style="background: #48bb78; width: auto; padding: 12px 30px;">
                        ✅ Confirm & Apply
                    </button>
                    <a href="dashboard.jsp" class="btn-submit" style="background: #718096; width: auto; padding: 12px 30px; text-decoration: none; text-align: center;">
                        ← Cancel
                    </a>
                </div>
            </form>
        </div>
    </div>
</body>
</html>