package com.placement.util;

import java.sql.*;

public class DBConnection {
    // CHANGE THIS TO YOUR MYSQL PASSWORD
    private static final String PASSWORD = "root123"; 
    private static final String URL = "jdbc:mysql://localhost:3306/placement_system";
    private static final String USER = "root";
    
    static {
        try {
            // Load MySQL driver
            Class.forName("com.mysql.cj.jdbc.Driver");
            System.out.println("✅ MySQL JDBC Driver loaded successfully!");
        } catch (ClassNotFoundException e) {
            System.out.println("❌ MySQL JDBC Driver not found!");
            e.printStackTrace();
        }
    }
    
    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }
    
    // Test the connection
    public static void main(String[] args) {
        try (Connection conn = getConnection()) {
            System.out.println("✅ Connected to database successfully!");
            
            // Test query to check tables
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery("SHOW TABLES");
            System.out.println("\n📊 Tables in database:");
            while (rs.next()) {
                System.out.println("   - " + rs.getString(1));
            }
            
        } catch (SQLException e) {
            System.out.println("❌ Connection failed!");
            System.out.println("Error: " + e.getMessage());
            e.printStackTrace();
        }
    }
}