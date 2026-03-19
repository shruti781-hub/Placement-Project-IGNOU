package com.placement.dao;

import com.placement.util.DBConnection;
import java.sql.*;

public class AdminDAO {
    
    // Validate admin login
    public boolean validateAdmin(String username, String password) {
        String sql = "SELECT * FROM admin WHERE username = ? AND password = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, username);
            pstmt.setString(2, password);
            
            ResultSet rs = pstmt.executeQuery();
            return rs.next();
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Change admin password
    public boolean changePassword(String username, String oldPassword, String newPassword) {
        // First verify old password
        if (!validateAdmin(username, oldPassword)) {
            return false;
        }
        
        String sql = "UPDATE admin SET password = ? WHERE username = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, newPassword);
            pstmt.setString(2, username);
            
            return pstmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Test method
    public static void main(String[] args) {
        AdminDAO dao = new AdminDAO();
        
        // Test admin login (default: admin/admin123)
        boolean valid = dao.validateAdmin("admin", "admin123");
        System.out.println("Admin login valid: " + valid);
    }
}