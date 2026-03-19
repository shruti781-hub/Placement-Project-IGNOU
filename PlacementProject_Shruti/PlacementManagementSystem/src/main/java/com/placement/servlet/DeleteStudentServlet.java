package com.placement.servlet;

import com.placement.dao.StudentDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/admin/delete-student")
public class DeleteStudentServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private StudentDAO studentDAO = new StudentDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String idParam = request.getParameter("id");
        if (idParam != null) {
            try {
                int studentId = Integer.parseInt(idParam);
                boolean deleted = studentDAO.deleteStudent(studentId);
                
                if (deleted) {
                    response.sendRedirect(request.getContextPath() + "/admin/students.jsp?deleted=true");
                } else {
                    response.sendRedirect(request.getContextPath() + "/admin/students.jsp?error=delete_failed");
                }
            } catch (NumberFormatException e) {
                response.sendRedirect(request.getContextPath() + "/admin/students.jsp?error=invalid_id");
            }
        } else {
            response.sendRedirect(request.getContextPath() + "/admin/students.jsp?error=missing_id");
        }
    }
}