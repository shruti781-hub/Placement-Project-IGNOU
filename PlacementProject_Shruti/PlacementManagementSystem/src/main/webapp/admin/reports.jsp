<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.placement.dao.StudentDAO" %>
<%@ page import="com.placement.dao.CompanyDAO" %>
<%@ page import="com.placement.dao.OpportunityDAO" %>
<%@ page import="com.placement.dao.ApplicationDAO" %>
<%@ page import="com.placement.model.Student" %>
<%@ page import="com.placement.model.Company" %>
<%@ page import="com.placement.model.Opportunity" %>
<%@ page import="java.util.*" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    StudentDAO studentDAO = new StudentDAO();
    CompanyDAO companyDAO = new CompanyDAO();
    OpportunityDAO oppDAO = new OpportunityDAO();
    ApplicationDAO appDAO = new ApplicationDAO();
    
    // Basic Statistics
    int totalStudents = studentDAO.getAllStudents().size();
    int totalCompanies = companyDAO.getAllCompanies().size();
    int totalOpportunities = oppDAO.getAllOpportunities().size();
    int totalApplications = appDAO.getAllApplications().size();
    
    // Application Status Counts
    int appliedCount = appDAO.getApplicationCountByStatus("Applied");
    int shortlistedCount = appDAO.getApplicationCountByStatus("Shortlisted");
    int selectedCount = appDAO.getApplicationCountByStatus("Selected");
    int rejectedCount = appDAO.getApplicationCountByStatus("Rejected");
    
    // Opportunity Types
    int placementCount = oppDAO.getPlacementCount();
    int internshipCount = oppDAO.getInternshipCount();
    
    // Student Status
    int pendingStudents = studentDAO.getPendingStudents().size();
    int approvedStudents = studentDAO.getApprovedStudentsCount();
    
    // Company Status
    int pendingCompanies = companyDAO.getPendingCompaniesCount();
    int approvedCompanies = companyDAO.getApprovedCompaniesCount();
    
    // Department-wise applications (mock data - you can enhance this)
    Map<String, Integer> deptApplications = new LinkedHashMap<>();
    deptApplications.put("Computer Science", 45);
    deptApplications.put("Information Technology", 32);
    deptApplications.put("Electronics", 28);
    deptApplications.put("Mechanical", 19);
    deptApplications.put("Civil", 12);
    
    // Current date for report generation
    String currentDate = new SimpleDateFormat("dd MMM yyyy").format(new Date());
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Reports & Analytics - Placement System</title>
    <link rel="stylesheet" href="../css/style.css">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <style>
        .reports-container {
            padding: 20px 0;
        }
        .report-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            flex-wrap: wrap;
        }
        .date-badge {
            background: #e2e8f0;
            padding: 8px 15px;
            border-radius: 20px;
            font-size: 14px;
        }
        .report-card {
            background: white;
            border-radius: 10px;
            padding: 20px;
            margin-bottom: 25px;
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
        }
        .report-title {
            font-size: 18px;
            font-weight: 600;
            color: #2d3748;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 2px solid #e2e8f0;
        }
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }
        .stat-item {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 20px;
            border-radius: 10px;
            text-align: center;
        }
        .stat-item.green {
            background: linear-gradient(135deg, #48bb78 0%, #38a169 100%);
        }
        .stat-item.orange {
            background: linear-gradient(135deg, #ed8936 0%, #dd6b20 100%);
        }
        .stat-item.red {
            background: linear-gradient(135deg, #f56565 0%, #c53030 100%);
        }
        .stat-value {
            font-size: 36px;
            font-weight: bold;
            margin: 10px 0;
        }
        .stat-label {
            font-size: 14px;
            opacity: 0.9;
        }
        .chart-row {
            display: flex;
            gap: 20px;
            margin-bottom: 30px;
            flex-wrap: wrap;
        }
        .chart-container {
            flex: 1;
            min-width: 300px;
            background: white;
            border-radius: 10px;
            padding: 20px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        .chart-container h3 {
            margin-top: 0;
            margin-bottom: 15px;
            color: #4a5568;
            font-size: 16px;
        }
        .data-table {
            width: 100%;
            border-collapse: collapse;
        }
        .data-table th {
            background: #f7fafc;
            padding: 12px;
            text-align: left;
            font-weight: 600;
            color: #4a5568;
        }
        .data-table td {
            padding: 10px 12px;
            border-bottom: 1px solid #e2e8f0;
        }
        .data-table tr:hover {
            background: #f7fafc;
        }
        .export-buttons {
            display: flex;
            gap: 10px;
            justify-content: flex-end;
            margin-bottom: 20px;
        }
        .export-btn {
            background: #48bb78;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 5px;
            cursor: pointer;
            font-weight: 500;
            display: inline-flex;
            align-items: center;
            gap: 5px;
        }
        .export-btn:hover {
            background: #38a169;
        }
        .print-btn {
            background: #667eea;
        }
        .print-btn:hover {
            background: #5a67d8;
        }
        .progress-bar {
            width: 100%;
            height: 10px;
            background: #e2e8f0;
            border-radius: 5px;
            overflow: hidden;
            margin-top: 5px;
        }
        .progress-fill {
            height: 100%;
            background: #667eea;
            border-radius: 5px;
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
                <a href="companies.jsp">Companies</a>
                <a href="applications.jsp">Applications</a>
                <a href="reports.jsp" style="font-weight: bold; color: #667eea;">Reports</a>
                <a href="../logout">Logout</a>
            </div>
        </div>
    </div>
    
    <div class="container reports-container">
        <div class="report-header">
            <h1>📊 Placement Reports & Analytics</h1>
            <span class="date-badge">Generated on: <%= currentDate %></span>
        </div>
        
        <!-- Export Buttons -->
        <div class="export-buttons">
            <button onclick="window.print()" class="export-btn print-btn">
                🖨️ Print Report
            </button>
            <button onclick="exportToExcel()" class="export-btn">
                📥 Export to Excel
            </button>
        </div>
        
        <!-- Key Statistics -->
        <div class="stats-grid">
            <div class="stat-item">
                <div class="stat-label">Total Students</div>
                <div class="stat-value"><%= totalStudents %></div>
                <div class="stat-label">👥 Registered</div>
            </div>
            <div class="stat-item green">
                <div class="stat-label">Active Companies</div>
                <div class="stat-value"><%= approvedCompanies %></div>
                <div class="stat-label">🏢 Approved</div>
            </div>
            <div class="stat-item orange">
                <div class="stat-label">Opportunities</div>
                <div class="stat-value"><%= totalOpportunities %></div>
                <div class="stat-label">📋 Posted</div>
            </div>
            <div class="stat-item red">
                <div class="stat-label">Applications</div>
                <div class="stat-value"><%= totalApplications %></div>
                <div class="stat-label">📝 Received</div>
            </div>
        </div>
        
        <!-- Charts Row 1 -->
        <div class="chart-row">
            <div class="chart-container">
                <h3>📊 Application Status Distribution</h3>
                <canvas id="statusChart" style="width:100%; height:250px;"></canvas>
            </div>
            
            <div class="chart-container">
                <h3>📈 Opportunity Types</h3>
                <canvas id="typeChart" style="width:100%; height:250px;"></canvas>
            </div>
        </div>
        
        <!-- Charts Row 2 -->
        <div class="chart-row">
            <div class="chart-container">
                <h3>👥 Student vs Company Status</h3>
                <canvas id="statusComparisonChart" style="width:100%; height:250px;"></canvas>
            </div>
            
            <div class="chart-container">
                <h3>🏛️ Department-wise Applications</h3>
                <canvas id="deptChart" style="width:100%; height:250px;"></canvas>
            </div>
        </div>
        
        <!-- Detailed Statistics Table -->
        <div class="report-card">
            <div class="report-title">📋 Detailed Statistics</div>
            <table class="data-table">
                <tr>
                    <th>Category</th>
                    <th>Count</th>
                    <th>Percentage</th>
                    <th>Progress</th>
                </tr>
                <tr>
                    <td>Total Students</td>
                    <td><strong><%= totalStudents %></strong></td>
                    <td>100%</td>
                    <td>
                        <div class="progress-bar">
                            <div class="progress-fill" style="width: 100%"></div>
                        </div>
                    </td>
                </tr>
                <tr>
                    <td>Approved Students</td>
                    <td><strong><%= approvedStudents %></strong></td>
                    <td><%= totalStudents > 0 ? (approvedStudents * 100 / totalStudents) : 0 %>%</td>
                    <td>
                        <div class="progress-bar">
                            <div class="progress-fill" style="width: <%= totalStudents > 0 ? (approvedStudents * 100 / totalStudents) : 0 %>%"></div>
                        </div>
                    </td>
                </tr>
                <tr>
                    <td>Pending Students</td>
                    <td><strong><%= pendingStudents %></strong></td>
                    <td><%= totalStudents > 0 ? (pendingStudents * 100 / totalStudents) : 0 %>%</td>
                    <td>
                        <div class="progress-bar">
                            <div class="progress-fill" style="width: <%= totalStudents > 0 ? (pendingStudents * 100 / totalStudents) : 0 %>%; background: #ed8936;"></div>
                        </div>
                    </td>
                </tr>
                <tr>
                    <td>Total Companies</td>
                    <td><strong><%= totalCompanies %></strong></td>
                    <td>100%</td>
                    <td>
                        <div class="progress-bar">
                            <div class="progress-fill" style="width: 100%"></div>
                        </div>
                    </td>
                </tr>
                <tr>
                    <td>Approved Companies</td>
                    <td><strong><%= approvedCompanies %></strong></td>
                    <td><%= totalCompanies > 0 ? (approvedCompanies * 100 / totalCompanies) : 0 %>%</td>
                    <td>
                        <div class="progress-bar">
                            <div class="progress-fill" style="width: <%= totalCompanies > 0 ? (approvedCompanies * 100 / totalCompanies) : 0 %>%"></div>
                        </div>
                    </td>
                </tr>
                <tr>
                    <td>Placement Opportunities</td>
                    <td><strong><%= placementCount %></strong></td>
                    <td><%= totalOpportunities > 0 ? (placementCount * 100 / totalOpportunities) : 0 %>%</td>
                    <td>
                        <div class="progress-bar">
                            <div class="progress-fill" style="width: <%= totalOpportunities > 0 ? (placementCount * 100 / totalOpportunities) : 0 %>%"></div>
                        </div>
                    </td>
                </tr>
                <tr>
                    <td>Internship Opportunities</td>
                    <td><strong><%= internshipCount %></strong></td>
                    <td><%= totalOpportunities > 0 ? (internshipCount * 100 / totalOpportunities) : 0 %>%</td>
                    <td>
                        <div class="progress-bar">
                            <div class="progress-fill" style="width: <%= totalOpportunities > 0 ? (internshipCount * 100 / totalOpportunities) : 0 %>%; background: #48bb78;"></div>
                        </div>
                    </td>
                </tr>
            </table>
        </div>
        
        <!-- Application Status Breakdown -->
        <div class="report-card">
            <div class="report-title">📊 Application Status Breakdown</div>
            <table class="data-table">
                <tr>
                    <th>Status</th>
                    <th>Count</th>
                    <th>Percentage</th>
                    <th>Progress</th>
                </tr>
                <tr>
                    <td><span style="background: #e2e8f0; padding: 3px 10px; border-radius: 15px;">Applied</span></td>
                    <td><strong><%= appliedCount %></strong></td>
                    <td><%= totalApplications > 0 ? (appliedCount * 100 / totalApplications) : 0 %>%</td>
                    <td>
                        <div class="progress-bar">
                            <div class="progress-fill" style="width: <%= totalApplications > 0 ? (appliedCount * 100 / totalApplications) : 0 %>%; background: #718096;"></div>
                        </div>
                    </td>
                </tr>
                <tr>
                    <td><span style="background: #c6f6d5; padding: 3px 10px; border-radius: 15px;">Shortlisted</span></td>
                    <td><strong><%= shortlistedCount %></strong></td>
                    <td><%= totalApplications > 0 ? (shortlistedCount * 100 / totalApplications) : 0 %>%</td>
                    <td>
                        <div class="progress-bar">
                            <div class="progress-fill" style="width: <%= totalApplications > 0 ? (shortlistedCount * 100 / totalApplications) : 0 %>%; background: #48bb78;"></div>
                        </div>
                    </td>
                </tr>
                <tr>
                    <td><span style="background: #9ae6b4; padding: 3px 10px; border-radius: 15px;">Selected</span></td>
                    <td><strong><%= selectedCount %></strong></td>
                    <td><%= totalApplications > 0 ? (selectedCount * 100 / totalApplications) : 0 %>%</td>
                    <td>
                        <div class="progress-bar">
                            <div class="progress-fill" style="width: <%= totalApplications > 0 ? (selectedCount * 100 / totalApplications) : 0 %>%; background: #38a169;"></div>
                        </div>
                    </td>
                </tr>
                <tr>
                    <td><span style="background: #fed7d7; padding: 3px 10px; border-radius: 15px;">Rejected</span></td>
                    <td><strong><%= rejectedCount %></strong></td>
                    <td><%= totalApplications > 0 ? (rejectedCount * 100 / totalApplications) : 0 %>%</td>
                    <td>
                        <div class="progress-bar">
                            <div class="progress-fill" style="width: <%= totalApplications > 0 ? (rejectedCount * 100 / totalApplications) : 0 %>%; background: #f56565;"></div>
                        </div>
                    </td>
                </tr>
            </table>
        </div>
        
        <!-- Department-wise Analysis -->
        <div class="report-card">
            <div class="report-title">🏛️ Department-wise Application Analysis</div>
            <table class="data-table">
                <tr>
                    <th>Department</th>
                    <th>Applications</th>
                    <th>Percentage</th>
                    <th>Progress</th>
                </tr>
                <% 
                    int totalDeptApps = 0;
                    for (int count : deptApplications.values()) {
                        totalDeptApps += count;
                    }
                    for (Map.Entry<String, Integer> entry : deptApplications.entrySet()) { 
                %>
                <tr>
                    <td><%= entry.getKey() %></td>
                    <td><strong><%= entry.getValue() %></strong></td>
                    <td><%= totalDeptApps > 0 ? (entry.getValue() * 100 / totalDeptApps) : 0 %>%</td>
                    <td>
                        <div class="progress-bar">
                            <div class="progress-fill" style="width: <%= totalDeptApps > 0 ? (entry.getValue() * 100 / totalDeptApps) : 0 %>%"></div>
                        </div>
                    </td>
                </tr>
                <% } %>
            </table>
        </div>
    </div>
    
    <script>
        // Application Status Chart
        new Chart(document.getElementById('statusChart'), {
            type: 'pie',
            data: {
                labels: ['Applied', 'Shortlisted', 'Selected', 'Rejected'],
                datasets: [{
                    data: [<%= appliedCount %>, <%= shortlistedCount %>, <%= selectedCount %>, <%= rejectedCount %>],
                    backgroundColor: ['#718096', '#48bb78', '#38a169', '#f56565']
                }]
            },
            options: {
                responsive: true,
                plugins: {
                    legend: {
                        position: 'bottom'
                    }
                }
            }
        });
        
        // Opportunity Type Chart
        new Chart(document.getElementById('typeChart'), {
            type: 'doughnut',
            data: {
                labels: ['Placement', 'Internship'],
                datasets: [{
                    data: [<%= placementCount %>, <%= internshipCount %>],
                    backgroundColor: ['#667eea', '#48bb78']
                }]
            },
            options: {
                responsive: true,
                plugins: {
                    legend: {
                        position: 'bottom'
                    }
                }
            }
        });
        
        // Status Comparison Chart
        new Chart(document.getElementById('statusComparisonChart'), {
            type: 'bar',
            data: {
                labels: ['Students', 'Companies'],
                datasets: [
                    {
                        label: 'Approved',
                        data: [<%= approvedStudents %>, <%= approvedCompanies %>],
                        backgroundColor: '#48bb78'
                    },
                    {
                        label: 'Pending',
                        data: [<%= pendingStudents %>, <%= pendingCompanies %>],
                        backgroundColor: '#ed8936'
                    }
                ]
            },
            options: {
                responsive: true,
                plugins: {
                    legend: {
                        position: 'bottom'
                    }
                },
                scales: {
                    y: {
                        beginAtZero: true
                    }
                }
            }
        });
        
        // Department-wise Chart
        new Chart(document.getElementById('deptChart'), {
            type: 'bar',
            data: {
                labels: [<%
                    int i = 0;
                    for (String dept : deptApplications.keySet()) {
                        out.print("'" + dept + "'");
                        if (i < deptApplications.size() - 1) out.print(", ");
                        i++;
                    }
                %>],
                datasets: [{
                    label: 'Applications',
                    data: [<%
                        i = 0;
                        for (int count : deptApplications.values()) {
                            out.print(count);
                            if (i < deptApplications.size() - 1) out.print(", ");
                            i++;
                        }
                    %>],
                    backgroundColor: '#667eea'
                }]
            },
            options: {
                responsive: true,
                plugins: {
                    legend: {
                        display: false
                    }
                }
            }
        });
        
        // Export to Excel function
        function exportToExcel() {
            let csv = [];
            let rows = document.querySelectorAll('.data-table tr');
            
            rows.forEach(row => {
                let cols = row.querySelectorAll('td, th');
                let rowData = [];
                cols.forEach(col => {
                    rowData.push('"' + col.innerText.replace(/"/g, '""') + '"');
                });
                csv.push(rowData.join(','));
            });
            
            let csvContent = csv.join('\n');
            let blob = new Blob([csvContent], { type: 'text/csv' });
            let url = window.URL.createObjectURL(blob);
            let a = document.createElement('a');
            a.href = url;
            a.download = 'placement_report_<%= currentDate %>.csv';
            a.click();
            window.URL.revokeObjectURL(url);
        }
    </script>
</body>
</html>