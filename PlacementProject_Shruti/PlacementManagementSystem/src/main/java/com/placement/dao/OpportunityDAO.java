package com.placement.dao;

import com.placement.model.Opportunity;
import com.placement.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class OpportunityDAO {
    
    // Post new opportunity
    public boolean postOpportunity(Opportunity opportunity) {
        String sql = "INSERT INTO opportunities (company_id, title, description, eligibility_criteria, last_date, type, status) VALUES (?, ?, ?, ?, ?, ?, 'Open')";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, opportunity.getCompanyId());
            pstmt.setString(2, opportunity.getTitle());
            pstmt.setString(3, opportunity.getDescription());
            pstmt.setString(4, opportunity.getEligibilityCriteria());
            pstmt.setString(5, opportunity.getLastDate());
            pstmt.setString(6, opportunity.getType());
            
            int result = pstmt.executeUpdate();
            return result > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Get all open opportunities (for students)
    public List<Opportunity> getAllOpenOpportunities() {
        List<Opportunity> opportunities = new ArrayList<>();
        String sql = "SELECT o.*, c.company_name FROM opportunities o " +
                     "JOIN companies c ON o.company_id = c.company_id " +
                     "WHERE o.status = 'Open' AND o.last_date >= CURDATE() " +
                     "ORDER BY o.created_at DESC";
        
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                Opportunity opp = new Opportunity();
                opp.setOpportunityId(rs.getInt("opportunity_id"));
                opp.setCompanyId(rs.getInt("company_id"));
                opp.setCompanyName(rs.getString("company_name"));
                opp.setTitle(rs.getString("title"));
                opp.setDescription(rs.getString("description"));
                opp.setEligibilityCriteria(rs.getString("eligibility_criteria"));
                opp.setLastDate(rs.getString("last_date"));
                opp.setType(rs.getString("type"));
                opp.setStatus(rs.getString("status"));
                opp.setCreatedAt(rs.getString("created_at"));
                opportunities.add(opp);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return opportunities;
    }
    
    // ===== NEW METHOD: Get opportunities by company =====
    public List<Opportunity> getOpportunitiesByCompany(int companyId) {
        List<Opportunity> opportunities = new ArrayList<>();
        String sql = "SELECT * FROM opportunities WHERE company_id = ? ORDER BY created_at DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, companyId);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                Opportunity opp = new Opportunity();
                opp.setOpportunityId(rs.getInt("opportunity_id"));
                opp.setCompanyId(rs.getInt("company_id"));
                opp.setTitle(rs.getString("title"));
                opp.setDescription(rs.getString("description"));
                opp.setEligibilityCriteria(rs.getString("eligibility_criteria"));
                opp.setLastDate(rs.getString("last_date"));
                opp.setType(rs.getString("type"));
                opp.setStatus(rs.getString("status"));
                opp.setCreatedAt(rs.getString("created_at"));
                opportunities.add(opp);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return opportunities;
    }
    
    // Get opportunity by ID
    public Opportunity getOpportunityById(int opportunityId) {
        String sql = "SELECT o.*, c.company_name FROM opportunities o " +
                     "JOIN companies c ON o.company_id = c.company_id " +
                     "WHERE o.opportunity_id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, opportunityId);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                Opportunity opp = new Opportunity();
                opp.setOpportunityId(rs.getInt("opportunity_id"));
                opp.setCompanyId(rs.getInt("company_id"));
                opp.setCompanyName(rs.getString("company_name"));
                opp.setTitle(rs.getString("title"));
                opp.setDescription(rs.getString("description"));
                opp.setEligibilityCriteria(rs.getString("eligibility_criteria"));
                opp.setLastDate(rs.getString("last_date"));
                opp.setType(rs.getString("type"));
                opp.setStatus(rs.getString("status"));
                opp.setCreatedAt(rs.getString("created_at"));
                return opp;
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    // Update opportunity status (Close/Open)
    public boolean updateOpportunityStatus(int opportunityId, String status) {
        String sql = "UPDATE opportunities SET status=? WHERE opportunity_id=?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, status);
            pstmt.setInt(2, opportunityId);
            
            int result = pstmt.executeUpdate();
            return result > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Delete opportunity
    public boolean deleteOpportunity(int opportunityId) {
        String sql = "DELETE FROM opportunities WHERE opportunity_id=?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, opportunityId);
            
            int result = pstmt.executeUpdate();
            return result > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Get all opportunities (for admin)
    public List<Opportunity> getAllOpportunities() {
        List<Opportunity> opportunities = new ArrayList<>();
        String sql = "SELECT o.*, c.company_name FROM opportunities o " +
                     "JOIN companies c ON o.company_id = c.company_id " +
                     "ORDER BY o.created_at DESC";
        
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                Opportunity opp = new Opportunity();
                opp.setOpportunityId(rs.getInt("opportunity_id"));
                opp.setCompanyId(rs.getInt("company_id"));
                opp.setCompanyName(rs.getString("company_name"));
                opp.setTitle(rs.getString("title"));
                opp.setType(rs.getString("type"));
                opp.setStatus(rs.getString("status"));
                opp.setLastDate(rs.getString("last_date"));
                opp.setCreatedAt(rs.getString("created_at"));
                opportunities.add(opp);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return opportunities;
    }
    
    // Get opportunities by company (with company name)
    public List<Opportunity> getOpportunitiesByCompanyWithName(int companyId) {
        List<Opportunity> opportunities = new ArrayList<>();
        String sql = "SELECT o.*, c.company_name FROM opportunities o " +
                     "JOIN companies c ON o.company_id = c.company_id " +
                     "WHERE o.company_id = ? ORDER BY o.created_at DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, companyId);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                Opportunity opp = new Opportunity();
                opp.setOpportunityId(rs.getInt("opportunity_id"));
                opp.setCompanyId(rs.getInt("company_id"));
                opp.setCompanyName(rs.getString("company_name"));
                opp.setTitle(rs.getString("title"));
                opp.setDescription(rs.getString("description"));
                opp.setEligibilityCriteria(rs.getString("eligibility_criteria"));
                opp.setLastDate(rs.getString("last_date"));
                opp.setType(rs.getString("type"));
                opp.setStatus(rs.getString("status"));
                opp.setCreatedAt(rs.getString("created_at"));
                opportunities.add(opp);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return opportunities;
    }
    
    // Get opportunities by type (Placement/Internship)
    public List<Opportunity> getOpportunitiesByType(String type) {
        List<Opportunity> opportunities = new ArrayList<>();
        String sql = "SELECT o.*, c.company_name FROM opportunities o " +
                     "JOIN companies c ON o.company_id = c.company_id " +
                     "WHERE o.type = ? AND o.status = 'Open' ORDER BY o.last_date ASC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, type);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                Opportunity opp = new Opportunity();
                opp.setOpportunityId(rs.getInt("opportunity_id"));
                opp.setCompanyId(rs.getInt("company_id"));
                opp.setCompanyName(rs.getString("company_name"));
                opp.setTitle(rs.getString("title"));
                opp.setDescription(rs.getString("description"));
                opp.setEligibilityCriteria(rs.getString("eligibility_criteria"));
                opp.setLastDate(rs.getString("last_date"));
                opp.setType(rs.getString("type"));
                opp.setStatus(rs.getString("status"));
                opportunities.add(opp);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return opportunities;
    }
    
    // Search opportunities by title or company
    public List<Opportunity> searchOpportunities(String searchTerm) {
        List<Opportunity> opportunities = new ArrayList<>();
        String sql = "SELECT o.*, c.company_name FROM opportunities o " +
                     "JOIN companies c ON o.company_id = c.company_id " +
                     "WHERE (o.title LIKE ? OR c.company_name LIKE ?) AND o.status = 'Open' " +
                     "ORDER BY o.last_date ASC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            String pattern = "%" + searchTerm + "%";
            pstmt.setString(1, pattern);
            pstmt.setString(2, pattern);
            
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                Opportunity opp = new Opportunity();
                opp.setOpportunityId(rs.getInt("opportunity_id"));
                opp.setCompanyId(rs.getInt("company_id"));
                opp.setCompanyName(rs.getString("company_name"));
                opp.setTitle(rs.getString("title"));
                opp.setDescription(rs.getString("description"));
                opp.setEligibilityCriteria(rs.getString("eligibility_criteria"));
                opp.setLastDate(rs.getString("last_date"));
                opp.setType(rs.getString("type"));
                opp.setStatus(rs.getString("status"));
                opportunities.add(opp);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return opportunities;
    }
    
    // Get opportunities by eligibility criteria
    public List<Opportunity> getOpportunitiesByEligibility(String course, int year) {
        List<Opportunity> opportunities = new ArrayList<>();
        String sql = "SELECT o.*, c.company_name FROM opportunities o " +
                     "JOIN companies c ON o.company_id = c.company_id " +
                     "WHERE o.status = 'Open' AND o.eligibility_criteria LIKE ? " +
                     "ORDER BY o.last_date ASC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            String criteria = "%" + course + "%" + year + "%";
            pstmt.setString(1, criteria);
            
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                Opportunity opp = new Opportunity();
                opp.setOpportunityId(rs.getInt("opportunity_id"));
                opp.setCompanyId(rs.getInt("company_id"));
                opp.setCompanyName(rs.getString("company_name"));
                opp.setTitle(rs.getString("title"));
                opp.setDescription(rs.getString("description"));
                opp.setEligibilityCriteria(rs.getString("eligibility_criteria"));
                opp.setLastDate(rs.getString("last_date"));
                opp.setType(rs.getString("type"));
                opp.setStatus(rs.getString("status"));
                opportunities.add(opp);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return opportunities;
    }
    
    // Get opportunity statistics
    public int getTotalOpportunities() {
        String sql = "SELECT COUNT(*) as count FROM opportunities";
        
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            if (rs.next()) {
                return rs.getInt("count");
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
    
    public int getOpenOpportunitiesCount() {
        String sql = "SELECT COUNT(*) as count FROM opportunities WHERE status = 'Open'";
        
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            if (rs.next()) {
                return rs.getInt("count");
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
    
    public int getClosedOpportunitiesCount() {
        String sql = "SELECT COUNT(*) as count FROM opportunities WHERE status = 'Closed'";
        
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            if (rs.next()) {
                return rs.getInt("count");
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
    
    public int getPlacementCount() {
        String sql = "SELECT COUNT(*) as count FROM opportunities WHERE type = 'Placement'";
        
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            if (rs.next()) {
                return rs.getInt("count");
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
    
    public int getInternshipCount() {
        String sql = "SELECT COUNT(*) as count FROM opportunities WHERE type = 'Internship'";
        
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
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
        OpportunityDAO dao = new OpportunityDAO();
        
        System.out.println("=== OpportunityDAO Test ===\n");
        
        // Test 1: Get all open opportunities
        System.out.println("All open opportunities:");
        List<Opportunity> openOpps = dao.getAllOpenOpportunities();
        for (Opportunity opp : openOpps) {
            System.out.println(" - " + opp.getTitle() + " at " + opp.getCompanyName() + 
                             " (" + opp.getType() + ") - Last Date: " + opp.getLastDate());
        }
        
        // Test 2: Get opportunities by company (if company_id = 1 exists)
        System.out.println("\nOpportunities for company ID 1:");
        List<Opportunity> companyOpps = dao.getOpportunitiesByCompany(1);
        for (Opportunity opp : companyOpps) {
            System.out.println(" - " + opp.getTitle() + " (" + opp.getStatus() + ")");
        }
        
        // Test 3: Get statistics
        System.out.println("\nStatistics:");
        System.out.println("Total Opportunities: " + dao.getTotalOpportunities());
        System.out.println("Open: " + dao.getOpenOpportunitiesCount());
        System.out.println("Closed: " + dao.getClosedOpportunitiesCount());
        System.out.println("Placements: " + dao.getPlacementCount());
        System.out.println("Internships: " + dao.getInternshipCount());
    }
}