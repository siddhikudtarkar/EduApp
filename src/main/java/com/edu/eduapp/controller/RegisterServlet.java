package com.edu.eduapp.controller;

import com.edu.eduapp.model.Student;
import com.edu.eduapp.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

/**
 * Servlet implementation class RegisterServlet
 * This servlet handles the student registration process.
 */
@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        
        // 1. Retrieve user input from the JSP form using the 'name' attributes
        String fName = request.getParameter("fname"); 
        String lName = request.getParameter("lname");
        String email = request.getParameter("email");
        String mobile = request.getParameter("mobile");
        String pass = request.getParameter("password");

        Session session = null;
        Transaction tx = null;

        try {
            // 2. Open a new Hibernate session from the Utility class
            session = HibernateUtil.getSessionFactory().openSession();
            
            // 3. Start a database transaction
            tx = session.beginTransaction();

            // 4. Create a new Student entity object and set its properties
            Student st = new Student();
            st.setFirstName(fName);
            st.setLastName(lName);
            st.setEmail(email);
            st.setMobileNo(mobile);
            st.setPassword(pass);
            st.setRole("STUDENT"); // Default role assigned to new registrations
            st.setAttempts(0);      // Initialize test attempts to zero

            // 5. Use the session to persist (save) the student object to Oracle
            session.persist(st);
            
            // 6. Commit the transaction to make the changes permanent
            tx.commit();
            
            // 7. Success: Redirect to login page with a success message
            response.sendRedirect("login.jsp?msg=success");

        } catch (Exception e) {
            // 8. Error handling: Rollback changes if something goes wrong (e.g., duplicate email)
            if (tx != null && tx.getStatus().canRollback()) {
                tx.rollback();
            }
            
            // Log the error for the developer to see in the IDE console
            e.printStackTrace(); 
            
            // Redirect back to registration page with an error flag
            response.sendRedirect("register.jsp?error=1");
        } finally {
            // 9. Always close the session to release database connection resources
            if (session != null) {
                session.close();
            }
        }
    }
}