package com.placement.dao;

import com.placement.model.Student;
import com.placement.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class StudentDAO {
    
    // Register new student
    public boolean registerStudent(Student student) {
        String sql = "INSERT INTO students (name, email, password, course, year, department, phone, address, status) VALUES (?, ?, ?, ?, ?, ?, ?, ?, 'pending')";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, student.getName());
            pstmt.setString(2, student.getEmail());
            pstmt.setString(3, student.getPassword());
            pstmt.setString(4, student.getCourse());
            pstmt.setInt(5, student.getYear());
            pstmt.setString(6, student.getDepartment());
            pstmt.setString(7, student.getPhone());
            pstmt.setString(8, student.getAddress());
            
            int result = pstmt.executeUpdate();
            return result > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Student login validation
    public Student validateStudent(String email, String password) {
        String sql = "SELECT * FROM students WHERE email = ? AND password = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, email);
            pstmt.setString(2, password);
            
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                Student student = new Student();
                student.setStudentId(rs.getInt("student_id"));
                student.setName(rs.getString("name"));
                student.setEmail(rs.getString("email"));
                student.setPassword(rs.getString("password"));
                student.setCourse(rs.getString("course"));
                student.setYear(rs.getInt("year"));
                student.setDepartment(rs.getString("department"));
                student.setPhone(rs.getString("phone"));
                student.setAddress(rs.getString("address"));
                student.setResumePath(rs.getString("resume_path"));
                student.setStatus(rs.getString("status"));
                student.setCreatedAt(rs.getString("created_at"));
                return student;
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    // Get student by ID
    public Student getStudentById(int studentId) {
        String sql = "SELECT * FROM students WHERE student_id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, studentId);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                Student student = new Student();
                student.setStudentId(rs.getInt("student_id"));
                student.setName(rs.getString("name"));
                student.setEmail(rs.getString("email"));
                student.setCourse(rs.getString("course"));
                student.setYear(rs.getInt("year"));
                student.setDepartment(rs.getString("department"));
                student.setPhone(rs.getString("phone"));
                student.setAddress(rs.getString("address"));
                student.setResumePath(rs.getString("resume_path"));
                student.setStatus(rs.getString("status"));
                return student;
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    // Update student profile
    public boolean updateStudent(Student student) {
        String sql = "UPDATE students SET name=?, course=?, year=?, department=?, phone=?, address=?, resume_path=? WHERE student_id=?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, student.getName());
            pstmt.setString(2, student.getCourse());
            pstmt.setInt(3, student.getYear());
            pstmt.setString(4, student.getDepartment());
            pstmt.setString(5, student.getPhone());
            pstmt.setString(6, student.getAddress());
            pstmt.setString(7, student.getResumePath());
            pstmt.setInt(8, student.getStudentId());
            
            return pstmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Get all students (for admin)
    public List<Student> getAllStudents() {
        List<Student> students = new ArrayList<>();
        String sql = "SELECT * FROM students ORDER BY created_at DESC";
        
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                Student student = new Student();
                student.setStudentId(rs.getInt("student_id"));
                student.setName(rs.getString("name"));
                student.setEmail(rs.getString("email"));
                student.setCourse(rs.getString("course"));
                student.setYear(rs.getInt("year"));
                student.setDepartment(rs.getString("department"));
                student.setPhone(rs.getString("phone"));
                student.setStatus(rs.getString("status"));
                students.add(student);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return students;
    }
    
    // ===== NEW METHOD: Get pending students (for admin) =====
    public List<Student> getPendingStudents() {
        List<Student> students = new ArrayList<>();
        String sql = "SELECT * FROM students WHERE status = 'pending' ORDER BY created_at DESC";
        
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                Student student = new Student();
                student.setStudentId(rs.getInt("student_id"));
                student.setName(rs.getString("name"));
                student.setEmail(rs.getString("email"));
                student.setCourse(rs.getString("course"));
                student.setYear(rs.getInt("year"));
                student.setDepartment(rs.getString("department"));
                student.setPhone(rs.getString("phone"));
                student.setAddress(rs.getString("address"));
                student.setStatus(rs.getString("status"));
                students.add(student);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return students;
    }
    
    // Approve/reject student registration
    public boolean updateStudentStatus(int studentId, String status) {
        String sql = "UPDATE students SET status=? WHERE student_id=?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, status);
            pstmt.setInt(2, studentId);
            
            return pstmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Check if email exists
    public boolean isEmailExists(String email) {
        String sql = "SELECT student_id FROM students WHERE email = ?";
        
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
    
 // Delete student
    public boolean deleteStudent(int studentId) {
        String sql = "DELETE FROM students WHERE student_id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, studentId);
            int result = pstmt.executeUpdate();
            return result > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // Get approved students count
    public int getApprovedStudentsCount() {
        String sql = "SELECT COUNT(*) as count FROM students WHERE status = 'approved'";
        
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

    // Get rejected students count
    public int getRejectedStudentsCount() {
        String sql = "SELECT COUNT(*) as count FROM students WHERE status = 'rejected'";
        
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
    
 // Admin update student (including status)
    public boolean adminUpdateStudent(Student student) {
        String sql = "UPDATE students SET name=?, course=?, year=?, department=?, phone=?, address=?, status=? WHERE student_id=?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, student.getName());
            pstmt.setString(2, student.getCourse());
            pstmt.setInt(3, student.getYear());
            pstmt.setString(4, student.getDepartment());
            pstmt.setString(5, student.getPhone());
            pstmt.setString(6, student.getAddress());
            pstmt.setString(7, student.getStatus());
            pstmt.setInt(8, student.getStudentId());
            
            int result = pstmt.executeUpdate();
            return result > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
 // Get approved students count
    public int getApprovedStudentsCount() {
        String sql = "SELECT COUNT(*) as count FROM students WHERE status = 'approved'";
        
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
        StudentDAO dao = new StudentDAO();
        
        System.out.println("Testing email check:");
        boolean exists = dao.isEmailExists("john@test.com");
        System.out.println("Email john@test.com exists: " + exists);
        
        System.out.println("\nAll students in database:");
        List<Student> students = dao.getAllStudents();
        for (Student s : students) {
            System.out.println(" - " + s.getName() + " (" + s.getEmail() + ") - " + s.getStatus());
        }
        
        System.out.println("\nPending students:");
        List<Student> pending = dao.getPendingStudents();
        for (Student s : pending) {
            System.out.println(" - " + s.getName() + " (" + s.getEmail() + ")");
        }
    }
}