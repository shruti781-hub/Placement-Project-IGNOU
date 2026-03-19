package com.placement.servlet;

import com.placement.dao.StudentDAO;
import com.placement.model.Student;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/admin/update-student")
public class UpdateStudentServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private StudentDAO studentDAO = new StudentDAO();
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            // Get form parameters
            int studentId = Integer.parseInt(request.getParameter("studentId"));
            String name = request.getParameter("name");
            String course = request.getParameter("course");
            int year = Integer.parseInt(request.getParameter("year"));
            String department = request.getParameter("department");
            String phone = request.getParameter("phone");
            String address = request.getParameter("address");
            String status = request.getParameter("status");
            
            // Create student object
            Student student = new Student();
            student.setStudentId(studentId);
            student.setName(name);
            student.setCourse(course);
            student.setYear(year);
            student.setDepartment(department);
            student.setPhone(phone);
            student.setAddress(address);
            student.setStatus(status);
            
            // Update in database
            boolean updated = studentDAO.adminUpdateStudent(student);
            
            if (updated) {
                response.sendRedirect(request.getContextPath() + "/admin/students.jsp?updated=true");
            } else {
                response.sendRedirect(request.getContextPath() + "/admin/edit-student.jsp?id=" + studentId + "&error=true");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/admin/students.jsp?error=update_failed");
        }
    }
}