package com.placement.servlet;

import com.placement.dao.CompanyDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/admin/approve-company")
public class ApproveCompanyServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private CompanyDAO companyDAO = new CompanyDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String idParam = request.getParameter("id");
        if (idParam != null) {
            try {
                int companyId = Integer.parseInt(idParam);
                companyDAO.updateCompanyStatus(companyId, "approved");
                response.sendRedirect(request.getContextPath() + "/admin/dashboard.jsp?approved=true");
            } catch (NumberFormatException e) {
                response.sendRedirect(request.getContextPath() + "/admin/dashboard.jsp?error=invalid");
            }
        } else {
            response.sendRedirect(request.getContextPath() + "/admin/dashboard.jsp?error=missing");
        }
    }
}