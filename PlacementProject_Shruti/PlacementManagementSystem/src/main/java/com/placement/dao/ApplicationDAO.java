package com.placement.dao;

import com.placement.model.Application;
import com.placement.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ApplicationDAO {
    
    // Apply for opportunity
    public boolean applyForOpportunity(Application application) {
        // Check if already applied
        if (hasApplied(application.getStudentId(), application.getOpportunityId())) {
            return false; // Already applied
        }
        
        String sql = "INSERT INTO applications (student_id, opportunity_id, status) VALUES (?, ?, 'Applied')";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, application.getStudentId());
            pstmt.setInt(2, application.getOpportunityId());
            
            int result = pstmt.executeUpdate();
            return result > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Check if student already applied
    public boolean hasApplied(int studentId, int opportunityId) {
        String sql = "SELECT application_id FROM applications WHERE student_id = ? AND opportunity_id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, studentId);
            pstmt.setInt(2, opportunityId);
            ResultSet rs = pstmt.executeQuery();
            
            return rs.next(); // Returns true if already applied
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Get applications by student
    public List<Application> getApplicationsByStudent(int studentId) {
        List<Application> applications = new ArrayList<>();
        String sql = "SELECT a.*, o.title, c.company_name FROM applications a " +
                     "JOIN opportunities o ON a.opportunity_id = o.opportunity_id " +
                     "JOIN companies c ON o.company_id = c.company_id " +
                     "WHERE a.student_id = ? ORDER BY a.application_date DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, studentId);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                Application app = new Application();
                app.setApplicationId(rs.getInt("application_id"));
                app.setStudentId(rs.getInt("student_id"));
                app.setOpportunityId(rs.getInt("opportunity_id"));
                app.setOpportunityTitle(rs.getString("title"));
                app.setCompanyName(rs.getString("company_name"));
                app.setApplicationDate(rs.getString("application_date"));
                app.setStatus(rs.getString("status"));
                applications.add(app);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return applications;
    }
    
    // Get applications by opportunity (for company)
    public List<Application> getApplicationsByOpportunity(int opportunityId) {
        List<Application> applications = new ArrayList<>();
        String sql = "SELECT a.*, s.name, s.email, s.course, s.year, s.department FROM applications a " +
                     "JOIN students s ON a.student_id = s.student_id " +
                     "WHERE a.opportunity_id = ? ORDER BY a.application_date DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, opportunityId);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                Application app = new Application();
                app.setApplicationId(rs.getInt("application_id"));
                app.setStudentId(rs.getInt("student_id"));
                app.setStudentName(rs.getString("name"));
                app.setOpportunityId(rs.getInt("opportunity_id"));
                app.setApplicationDate(rs.getString("application_date"));
                app.setStatus(rs.getString("status"));
                applications.add(app);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return applications;
    }
    
 // Update application status (Shortlist/Select/Reject)
    public boolean updateApplicationStatus(int applicationId, String status) {
        String sql = "UPDATE applications SET status=? WHERE application_id=?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            System.out.println("Updating application " + applicationId + " to status: " + status);
            
            pstmt.setString(1, status);
            pstmt.setInt(2, applicationId);
            
            int result = pstmt.executeUpdate();
            System.out.println("Update result: " + result + " rows affected");
            return result > 0;
            
        } catch (SQLException e) {
            System.out.println("❌ SQL Error: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
    
 // Get all applications (for admin) with student names
    public List<Application> getAllApplications() {
        List<Application> applications = new ArrayList<>();
        String sql = "SELECT a.*, s.name as student_name, o.title, c.company_name FROM applications a " +
                     "JOIN students s ON a.student_id = s.student_id " +
                     "JOIN opportunities o ON a.opportunity_id = o.opportunity_id " +
                     "JOIN companies c ON o.company_id = c.company_id " +
                     "ORDER BY a.application_date DESC";
        
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                Application app = new Application();
                app.setApplicationId(rs.getInt("application_id"));
                app.setStudentId(rs.getInt("student_id"));
                app.setStudentName(rs.getString("student_name"));
                app.setOpportunityId(rs.getInt("opportunity_id"));
                app.setOpportunityTitle(rs.getString("title"));
                app.setCompanyName(rs.getString("company_name"));
                app.setApplicationDate(rs.getString("application_date"));
                app.setStatus(rs.getString("status"));
                applications.add(app);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return applications;
    }
    
    // Get application statistics
    public int getApplicationCountByStatus(String status) {
        String sql = "SELECT COUNT(*) as count FROM applications WHERE status=?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, status);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return rs.getInt("count");
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
    
    // Test method
    public static void main(String[] args) {
        ApplicationDAO dao = new ApplicationDAO();
        
        System.out.println("All Applications:");
        List<Application> applications = dao.getAllApplications();
        for (Application app : applications) {
            System.out.println(" - " + app.getStudentName() + " applied for " + 
                             app.getOpportunityTitle() + " at " + app.getCompanyName() +
                             " [Status: " + app.getStatus() + "]");
        }
        
        System.out.println("\nStatistics:");
        System.out.println("Applied: " + dao.getApplicationCountByStatus("Applied"));
        System.out.println("Shortlisted: " + dao.getApplicationCountByStatus("Shortlisted"));
        System.out.println("Selected: " + dao.getApplicationCountByStatus("Selected"));
    }
}