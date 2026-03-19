package com.placement.servlet;

import com.placement.dao.StudentDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/admin/approve-student")
public class ApproveStudentServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private StudentDAO studentDAO = new StudentDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String idParam = request.getParameter("id");
        if (idParam != null) {
            try {
                int studentId = Integer.parseInt(idParam);
                studentDAO.updateStudentStatus(studentId, "approved");
                response.sendRedirect(request.getContextPath() + "/admin/dashboard.jsp?approved=true");
            } catch (NumberFormatException e) {
                response.sendRedirect(request.getContextPath() + "/admin/dashboard.jsp?error=invalid");
            }
        } else {
            response.sendRedirect(request.getContextPath() + "/admin/dashboard.jsp?error=missing");
        }
    }
}