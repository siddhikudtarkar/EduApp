package com.edu.eduapp.controller;

import com.edu.eduapp.model.Student;
import com.edu.eduapp.util.HibernateUtil;
import org.hibernate.Session;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String email = request.getParameter("email");
        String pass = request.getParameter("password");

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            // HQL: Select the Student where email and password match
            Student s = session.createQuery("FROM Student WHERE email = :e AND password = :p", Student.class)
                        .setParameter("e", email)
                        .setParameter("p", pass)
                        .uniqueResult();

            if (s != null) {
                HttpSession sess = request.getSession();
                
                // 1. Store basic student details
                sess.setAttribute("userEmail", s.getEmail());
                sess.setAttribute("userName", s.getFirstName());
                sess.setAttribute("userAttempts", s.getAttempts());
                
                // 2. NEW: Store the user's role (ADMIN or STUDENT)
                // This ensures the AdminReportServlet allows access
                sess.setAttribute("userRole", s.getRole());
                
                response.sendRedirect("index.jsp");
            } else {
                response.sendRedirect("login.jsp?error=invalid");
            }
        }
    }
}