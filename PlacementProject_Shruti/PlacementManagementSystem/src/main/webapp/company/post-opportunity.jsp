<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.placement.model.Company" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.util.Date" %>
<%
    Company company = (Company) session.getAttribute("company");
    if (company == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    // Get today's date in YYYY-MM-DD format for min attribute
    SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
    String today = sdf.format(new Date());
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Post Opportunity - Placement System</title>
    <link rel="stylesheet" href="../css/style.css">
    <script>
        // Ensure date is in correct format before submitting
        function validateForm() {
            var lastDate = document.getElementById("lastDate").value;
            if (!lastDate.match(/^\d{4}-\d{2}-\d{2}$/)) {
                alert("Please select a valid date using the date picker");
                return false;
            }
            return true;
        }
    </script>
</head>
<body>
    <div class="navbar">
        <div class="container">
            <h2>🏢 <%= company.getCompanyName() %></h2>
            <div class="nav-links">
                <a href="dashboard.jsp">Dashboard</a>
                <a href="post-opportunity.jsp">Post Opportunity</a>
                <a href="my-postings.jsp">My Postings</a>
                <a href="profile.jsp">Profile</a>
                <a href="../logout">Logout</a>
            </div>
        </div>
    </div>
    
    <div class="container">
        <div class="form-container">
            <h2>Post New Opportunity</h2>
            
            <% if (request.getAttribute("error") != null) { %>
                <div class="alert alert-error">
                    <%= request.getAttribute("error") %>
                </div>
            <% } %>
            
            <form action="post-opportunity" method="post" onsubmit="return validateForm()">
                <div class="form-group">
                    <label for="title">Job/Internship Title *</label>
                    <input type="text" id="title" name="title" required 
                           placeholder="e.g., Software Developer Intern">
                </div>
                
                <div class="form-group">
                    <label for="type">Opportunity Type *</label>
                    <select id="type" name="type" required>
                        <option value="">-- Select Type --</option>
                        <option value="Placement">Placement (Full-time)</option>
                        <option value="Internship">Internship</option>
                    </select>
                </div>
                
                <div class="form-group">
                    <label for="description">Description *</label>
                    <textarea id="description" name="description" rows="5" required 
                              placeholder="Describe the role, responsibilities, etc."></textarea>
                </div>
                
                <div class="form-group">
                    <label for="eligibility">Eligibility Criteria *</label>
                    <input type="text" id="eligibility" name="eligibility" required 
                           placeholder="e.g., BCA/MCA with 60%, Java knowledge">
                </div>
                
                <div class="form-group">
                    <label for="lastDate">Last Date to Apply *</label>
                    <input type="date" id="lastDate" name="lastDate" required 
                           min="<%= today %>"
                           value="<%= today %>">
                    <small style="color: #666;">Please use the date picker to select date (format: YYYY-MM-DD)</small>
                </div>
                
                <button type="submit" class="btn-submit">Post Opportunity</button>
            </form>
            
            <p style="text-align: center; margin-top: 20px;">
                <a href="dashboard.jsp">← Back to Dashboard</a>
            </p>
        </div>
    </div>
</body>
</html>