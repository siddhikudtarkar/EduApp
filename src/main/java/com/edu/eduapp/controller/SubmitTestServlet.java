package com.edu.eduapp.controller;

import com.edu.eduapp.model.Student;
import com.edu.eduapp.model.TestResult;
import com.edu.eduapp.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.Date;

/**
 * Servlet implementation for handling Test Submissions.
 * logic: Capture Answers -> Calculate Score -> Find Student -> Save Result with Answers.
 */
@WebServlet("/SubmitTestServlet")
public class SubmitTestServlet extends HttpServlet {
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        // 1. SESSION SECURITY CHECK
        HttpSession sessionObj = request.getSession();
        String email = (String) sessionObj.getAttribute("userEmail");
        
        if (email == null) {
            response.sendRedirect("login.jsp");
            return; 
        }

        Session hibernateSession = null;
        Transaction tx = null;

        try {
            // =================================================================
            // 2. CAPTURE ALL ANSWERS (From JSP Form)
            // =================================================================
            String q1 = request.getParameter("q1");
            String q2 = request.getParameter("q2");
            String q3 = request.getParameter("q3");
            String q4 = request.getParameter("q4");
            String q5 = request.getParameter("q5");

            // =================================================================
            // 3. SCORING LOGIC (Business Logic)
            // =================================================================
            int rawScore = 0;
            
            // Check each captured answer against the correct key
            if ("Structural testing".equals(q1)) rawScore += 10;
            if ("32 and 64".equals(q2)) rawScore += 10;
            if ("const".equals(q3)) rawScore += 10;
            if ("Addbatch()".equals(q4)) rawScore += 10;
            if ("All".equals(q5)) rawScore += 10;

            // Convert score to percentage (Total possible marks = 50)
            int percentage = (rawScore * 100) / 50; 
            
            // Calculate Discount based on project logic:
            int discount = 0;
            if (percentage == 100) {
                discount = 50;
            } else if (percentage >= 60) {
                discount = 30;
            } else if (percentage >= 40) {
                discount = 10;
            } else {
                discount = 0;
            }

            // =================================================================
            // 4. DATABASE OPERATIONS (Hibernate)
            // =================================================================
            hibernateSession = HibernateUtil.getSessionFactory().openSession();
            tx = hibernateSession.beginTransaction();

            // Find the Student in the database using their session email
            Query<Student> query = hibernateSession.createQuery("FROM Student WHERE email = :email", Student.class);
            query.setParameter("email", email);
            Student student = query.uniqueResult();

            if (student != null) {
                // A. Update the Student's total attempt count
                student.setAttempts(student.getAttempts() + 1);
                hibernateSession.merge(student); 

                // B. Create and Save the detailed TestResult
                TestResult result = new TestResult();
                result.setStudent(student);        
                result.setScorePercent(percentage);
                result.setDiscountPercent(discount);
                result.setTestDate(new Date());

                // CAPTURING ALL INDIVIDUAL ANSWERS IN DATABASE
                result.setAns1(q1);
                result.setAns2(q2);
                result.setAns3(q3);
                result.setAns4(q4);
                result.setAns5(q5);

                hibernateSession.persist(result);  
                tx.commit();

                // =================================================================
                // 5. UPDATE USER SESSION (For Display on score.jsp)
                // =================================================================
                sessionObj.setAttribute("userAttempts", student.getAttempts());
                sessionObj.setAttribute("lastScore", percentage);
                sessionObj.setAttribute("lastDiscount", discount);

                response.sendRedirect(request.getContextPath() + "/score.jsp");
            } else {
                throw new Exception("Student not found in database: " + email);
            }

        } catch (Exception e) {
            if (tx != null && tx.getStatus().canRollback()) {
                tx.rollback();
            }
            e.printStackTrace();
            response.sendRedirect("index.jsp?error=db_error");
        } finally {
            if (hibernateSession != null) {
                hibernateSession.close();
            }
        }
    }
}