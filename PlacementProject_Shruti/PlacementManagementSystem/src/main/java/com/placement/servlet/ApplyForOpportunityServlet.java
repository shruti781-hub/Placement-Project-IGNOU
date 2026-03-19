package com.placement.servlet;

import com.placement.dao.ApplicationDAO;
import com.placement.model.Application;
import com.placement.model.Student;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/student/apply")
public class ApplyForOpportunityServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private ApplicationDAO applicationDAO = new ApplicationDAO();
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        Student student = (Student) session.getAttribute("student");
        
        if (student == null) {
            response.sendRedirect(request.getContextPath() + "/student/login.jsp");
            return;
        }
        
        String oppIdParam = request.getParameter("opportunity_id");
        
        if (oppIdParam == null) {
            response.sendRedirect(request.getContextPath() + "/student/dashboard.jsp");
            return;
        }
        
        try {
            int opportunityId = Integer.parseInt(oppIdParam);
            
            // Check if already applied
            if (applicationDAO.hasApplied(student.getStudentId(), opportunityId)) {
                response.sendRedirect(request.getContextPath() + "/student/dashboard.jsp?error=already_applied");
                return;
            }
            
            Application application = new Application();
            application.setStudentId(student.getStudentId());
            application.setOpportunityId(opportunityId);
            
            boolean applied = applicationDAO.applyForOpportunity(application);
            
            if (applied) {
                response.sendRedirect(request.getContextPath() + "/student/dashboard.jsp?applied=true");
            } else {
                response.sendRedirect(request.getContextPath() + "/student/dashboard.jsp?error=failed");
            }
            
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/student/dashboard.jsp?error=invalid");
        }
    }
}