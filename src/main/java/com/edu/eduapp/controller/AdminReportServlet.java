package com.edu.eduapp.controller;

import com.edu.eduapp.model.TestResult;
import com.edu.eduapp.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.query.Query;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

/**
 * Servlet implementation for Admin Reporting.
 * Logic: Security Check -> Fetch All Data -> Send to View.
 */
@WebServlet("/AdminReportServlet")
public class AdminReportServlet extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        // 1. SECURITY CHECK (Role-Based Access Control)
        HttpSession session = request.getSession(false); // false = don't create new session if none exists
        
        // Check 1: Is user logged in?
        // Check 2: Is the role specifically "ADMIN"?
        if (session == null || session.getAttribute("userRole") == null || 
            !"ADMIN".equals(session.getAttribute("userRole"))) {
            
            // If they are not authorized, kick them out to the login page
            response.sendRedirect("login.jsp?error=unauthorized");
            return;
        }

        Session hibernateSession = null;

        try {
            // 2. FETCH DATA (Hibernate HQL)
            hibernateSession = HibernateUtil.getSessionFactory().openSession();
            
            // We want ALL results, ordered by date (newest first).
            // Notice: We query the CLASS 'TestResult', not the table 'TEST_RESULTS'.
            Query<TestResult> query = hibernateSession.createQuery("FROM TestResult tr ORDER BY tr.testDate DESC", TestResult.class);
            List<TestResult> reportList = query.list();

            // 3. SEND DATA TO JSP
            // We pack the list into the request object so the JSP can unpack it.
            request.setAttribute("reportData", reportList);
            
            // Forward (pass the baton) to the display page
            request.getRequestDispatcher("admin_reports.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("index.jsp?error=report_failed");
        } finally {
            if (hibernateSession != null) {
                hibernateSession.close();
            }
        }
    }
}
