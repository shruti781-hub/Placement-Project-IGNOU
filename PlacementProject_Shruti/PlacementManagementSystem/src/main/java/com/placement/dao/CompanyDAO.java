package com.placement.dao;

import com.placement.model.Company;
import com.placement.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CompanyDAO {
    
    // Register new company
    public boolean registerCompany(Company company) {
        String sql = "INSERT INTO companies (company_name, email, password, location, contact_person, contact_no, profile, status) VALUES (?, ?, ?, ?, ?, ?, ?, 'pending')";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, company.getCompanyName());
            pstmt.setString(2, company.getEmail());
            pstmt.setString(3, company.getPassword());
            pstmt.setString(4, company.getLocation());
            pstmt.setString(5, company.getContactPerson());
            pstmt.setString(6, company.getContactNo());
            pstmt.setString(7, company.getProfile());
            
            int result = pstmt.executeUpdate();
            return result > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Company login validation
    public Company validateCompany(String email, String password) {
        String sql = "SELECT * FROM companies WHERE email = ? AND password = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, email);
            pstmt.setString(2, password);
            
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                Company company = new Company();
                company.setCompanyId(rs.getInt("company_id"));
                company.setCompanyName(rs.getString("company_name"));
                company.setEmail(rs.getString("email"));
                company.setPassword(rs.getString("password"));
                company.setLocation(rs.getString("location"));
                company.setContactPerson(rs.getString("contact_person"));
                company.setContactNo(rs.getString("contact_no"));
                company.setProfile(rs.getString("profile"));
                company.setStatus(rs.getString("status"));
                company.setCreatedAt(rs.getString("created_at"));
                return company;
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    // Get company by ID
    public Company getCompanyById(int companyId) {
        String sql = "SELECT * FROM companies WHERE company_id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, companyId);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                Company company = new Company();
                company.setCompanyId(rs.getInt("company_id"));
                company.setCompanyName(rs.getString("company_name"));
                company.setEmail(rs.getString("email"));
                company.setLocation(rs.getString("location"));
                company.setContactPerson(rs.getString("contact_person"));
                company.setContactNo(rs.getString("contact_no"));
                company.setProfile(rs.getString("profile"));
                company.setStatus(rs.getString("status"));
                return company;
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    // ===== NEW METHOD: Update company profile =====
    public boolean updateCompany(Company company) {
        String sql = "UPDATE companies SET location=?, contact_person=?, contact_no=?, profile=? WHERE company_id=?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, company.getLocation());
            pstmt.setString(2, company.getContactPerson());
            pstmt.setString(3, company.getContactNo());
            pstmt.setString(4, company.getProfile());
            pstmt.setInt(5, company.getCompanyId());
            
            int result = pstmt.executeUpdate();
            return result > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Get all companies (for admin)
    public List<Company> getAllCompanies() {
        List<Company> companies = new ArrayList<>();
        String sql = "SELECT * FROM companies ORDER BY created_at DESC";
        
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                Company company = new Company();
                company.setCompanyId(rs.getInt("company_id"));
                company.setCompanyName(rs.getString("company_name"));
                company.setEmail(rs.getString("email"));
                company.setLocation(rs.getString("location"));
                company.setContactPerson(rs.getString("contact_person"));
                company.setContactNo(rs.getString("contact_no"));
                company.setStatus(rs.getString("status"));
                companies.add(company);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return companies;
    }
    
    // Get pending companies (for admin)
    public List<Company> getPendingCompanies() {
        List<Company> companies = new ArrayList<>();
        String sql = "SELECT * FROM companies WHERE status = 'pending' ORDER BY created_at DESC";
        
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                Company company = new Company();
                company.setCompanyId(rs.getInt("company_id"));
                company.setCompanyName(rs.getString("company_name"));
                company.setEmail(rs.getString("email"));
                company.setLocation(rs.getString("location"));
                company.setContactPerson(rs.getString("contact_person"));
                company.setContactNo(rs.getString("contact_no"));
                company.setProfile(rs.getString("profile"));
                company.setStatus(rs.getString("status"));
                companies.add(company);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return companies;
    }
    
    // Approve/reject company registration
    public boolean updateCompanyStatus(int companyId, String status) {
        String sql = "UPDATE companies SET status=? WHERE company_id=?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, status);
            pstmt.setInt(2, companyId);
            
            int result = pstmt.executeUpdate();
            return result > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Check if email exists
    public boolean isEmailExists(String email) {
        String sql = "SELECT company_id FROM companies WHERE email = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, email);
            ResultSet rs = pstmt.executeQuery();
            
            return rs.next();
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
 // Delete company (admin only)
    public boolean deleteCompany(int companyId) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        boolean success = false;
        
        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false); // Start transaction
            
            // First, delete all applications for opportunities of this company
            String deleteApplicationsSQL = "DELETE a FROM applications a " +
                                           "INNER JOIN opportunities o ON a.opportunity_id = o.opportunity_id " +
                                           "WHERE o.company_id = ?";
            pstmt = conn.prepareStatement(deleteApplicationsSQL);
            pstmt.setInt(1, companyId);
            pstmt.executeUpdate();
            pstmt.close();
            
            // Second, delete all opportunities of this company
            String deleteOpportunitiesSQL = "DELETE FROM opportunities WHERE company_id = ?";
            pstmt = conn.prepareStatement(deleteOpportunitiesSQL);
            pstmt.setInt(1, companyId);
            pstmt.executeUpdate();
            pstmt.close();
            
            // Finally, delete the company
            String deleteCompanySQL = "DELETE FROM companies WHERE company_id = ?";
            pstmt = conn.prepareStatement(deleteCompanySQL);
            pstmt.setInt(1, companyId);
            
            int result = pstmt.executeUpdate();
            
            if (result > 0) {
                conn.commit(); // Commit transaction
                success = true;
                System.out.println("✅ Company and all related records deleted successfully. Company ID: " + companyId);
            } else {
                conn.rollback(); // Rollback if company not found
                System.out.println("❌ Company not found with ID: " + companyId);
            }
            
        } catch (SQLException e) {
            System.out.println("❌ Error deleting company: " + e.getMessage());
            e.printStackTrace();
            try {
                if (conn != null) {
                    conn.rollback(); // Rollback on error
                }
            } catch (SQLException ex) {
                ex.printStackTrace();
            }
        } finally {
            try {
                if (pstmt != null) pstmt.close();
                if (conn != null) {
                    conn.setAutoCommit(true); // Reset auto-commit
                    conn.close();
                }
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        
        return success;
    }
    
    // Get approved companies (for dropdowns etc.)
    public List<Company> getApprovedCompanies() {
        List<Company> companies = new ArrayList<>();
        String sql = "SELECT company_id, company_name FROM companies WHERE status = 'approved' ORDER BY company_name";
        
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                Company company = new Company();
                company.setCompanyId(rs.getInt("company_id"));
                company.setCompanyName(rs.getString("company_name"));
                companies.add(company);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return companies;
    }
    
    // Search companies by name
    public List<Company> searchCompanies(String searchTerm) {
        List<Company> companies = new ArrayList<>();
        String sql = "SELECT * FROM companies WHERE company_name LIKE ? OR location LIKE ? ORDER BY company_name";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            String pattern = "%" + searchTerm + "%";
            pstmt.setString(1, pattern);
            pstmt.setString(2, pattern);
            
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                Company company = new Company();
                company.setCompanyId(rs.getInt("company_id"));
                company.setCompanyName(rs.getString("company_name"));
                company.setEmail(rs.getString("email"));
                company.setLocation(rs.getString("location"));
                company.setContactPerson(rs.getString("contact_person"));
                company.setContactNo(rs.getString("contact_no"));
                company.setStatus(rs.getString("status"));
                companies.add(company);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return companies;
    }
    
    // Get company statistics
    public int getTotalCompanies() {
        String sql = "SELECT COUNT(*) as count FROM companies";
        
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
    
    public int getPendingCompaniesCount() {
        String sql = "SELECT COUNT(*) as count FROM companies WHERE status = 'pending'";
        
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
    
    public int getApprovedCompaniesCount() {
        String sql = "SELECT COUNT(*) as count FROM companies WHERE status = 'approved'";
        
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
    
 // Get approved companies count
    public int getApprovedCompaniesCount() {
        String sql = "SELECT COUNT(*) as count FROM companies WHERE status = 'approved'";
        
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

    // Get pending companies count
    public int getPendingCompaniesCount() {
        String sql = "SELECT COUNT(*) as count FROM companies WHERE status = 'pending'";
        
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
    
 // Admin update company
    public boolean adminUpdateCompany(Company company) {
        String sql = "UPDATE companies SET company_name=?, location=?, contact_person=?, contact_no=?, profile=?, status=? WHERE company_id=?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, company.getCompanyName());
            pstmt.setString(2, company.getLocation());
            pstmt.setString(3, company.getContactPerson());
            pstmt.setString(4, company.getContactNo());
            pstmt.setString(5, company.getProfile());
            pstmt.setString(6, company.getStatus());
            pstmt.setInt(7, company.getCompanyId());
            
            int result = pstmt.executeUpdate();
            return result > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // Get approved companies count
    public int getApprovedCompaniesCount() {
        String sql = "SELECT COUNT(*) as count FROM companies WHERE status = 'approved'";
        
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

    // Get pending companies count
    public int getPendingCompaniesCount() {
        String sql = "SELECT COUNT(*) as count FROM companies WHERE status = 'pending'";
        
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
        CompanyDAO dao = new CompanyDAO();
        
        System.out.println("=== CompanyDAO Test ===\n");
        
        // Test 1: Get all companies
        System.out.println("All companies in database:");
        List<Company> allCompanies = dao.getAllCompanies();
        for (Company c : allCompanies) {
            System.out.println(" - " + c.getCompanyName() + " (" + c.getEmail() + ") - " + c.getStatus());
        }
        
        // Test 2: Get pending companies
        System.out.println("\nPending companies:");
        List<Company> pending = dao.getPendingCompanies();
        for (Company c : pending) {
            System.out.println(" - " + c.getCompanyName() + " (" + c.getEmail() + ")");
        }
        
        // Test 3: Get approved companies
        System.out.println("\nApproved companies:");
        List<Company> approved = dao.getApprovedCompanies();
        for (Company c : approved) {
            System.out.println(" - " + c.getCompanyName());
        }
        
        // Test 4: Get statistics
        System.out.println("\nStatistics:");
        System.out.println("Total Companies: " + dao.getTotalCompanies());
        System.out.println("Pending: " + dao.getPendingCompaniesCount());
        System.out.println("Approved: " + dao.getApprovedCompaniesCount());
    }
}