package com.placement.dao;

import com.placement.util.DBConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.Statement;

public class SimpleTest {
    public static void main(String[] args) {
        try {
            // Test 1: Database connection
            System.out.println("STEP 1: Testing database connection...");
            Connection conn = DBConnection.getConnection();
            System.out.println("✅ Connection successful!");
            
            // Test 2: Try to insert a test opportunity with YOUR company ID (3)
            System.out.println("\nSTEP 2: Testing insert with company ID 3...");
            String sql = "INSERT INTO opportunities (company_id, title, description, eligibility_criteria, last_date, type) VALUES (?, ?, ?, ?, ?, ?)";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            
            pstmt.setInt(1, 3);  // Your company ID
            pstmt.setString(2, "Test Job");
            pstmt.setString(3, "Test Description");
            pstmt.setString(4, "BCA/MCA");
            pstmt.setString(5, "2025-12-31");
            pstmt.setString(6, "Placement");
            
            int result = pstmt.executeUpdate();
            System.out.println("✅ Insert successful! Rows affected: " + result);
            
            // Test 3: Verify the insert worked
            System.out.println("\nSTEP 3: Verifying insert...");
            Statement stmt = conn.createStatement();
            var rs = stmt.executeQuery("SELECT * FROM opportunities WHERE company_id=3 ORDER BY opportunity_id DESC LIMIT 1");
            if (rs.next()) {
                System.out.println("✅ Found inserted opportunity:");
                System.out.println("   Title: " + rs.getString("title"));
                System.out.println("   Type: " + rs.getString("type"));
                System.out.println("   Status: " + rs.getString("status"));
            }
            
            conn.close();
            
        } catch (Exception e) {
            System.out.println("❌ Error: " + e.getMessage());
            e.printStackTrace();
        }
    }
}