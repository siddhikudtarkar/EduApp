<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>EduApp | Home</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <nav class="navbar">
        <div class="logo">EduApp</div>

        <div class="nav-links">
            <%
                // Fetch user info stored in session
                String user = (String) session.getAttribute("userName");
                String role = (String) session.getAttribute("userRole");
                
                // Get attempts from session (defaults to 0 if null)
                Integer attemptsObj = (Integer) session.getAttribute("userAttempts");
                int attempts = (attemptsObj != null) ? attemptsObj : 0;

                if (user != null) {
                    // Logic: Only Admin can see the Reports CTA
                    // FIXED: Removed extra { and using equalsIgnoreCase
                    if (role != null && role.equalsIgnoreCase("ADMIN")) {
            %>
                <a href="AdminReportServlet" style="color: #f1c40f; font-weight:bold; margin-right: 15px;">Reports</a>
            <% 
                    } 
            %>
                <span class="welcome-text">
                    Welcome, <b><%= user %></b>!
                </span>
                <a href="logout.jsp" class="btn-secondary">Logout</a>
            <% } else { %>
                <a href="login.jsp">Login</a>
                <a href="register.jsp">Register</a>
            <% } %>
        </div>
    </nav>

    <div class="hero-section">
        <h1>Learning Management System</h1>
        
        <% if(user != null) { %>
            <p>Your registration was successful! Explore your courses or take the challenge.</p>
            
            <div style="margin-top:20px;">
                <% 
                    // --- YOUR ATTEMPT LOGIC ---
                    if (attempts < 2) { 
                %>
                    <a href="test.jsp" class="btn-primary" style="padding: 10px 30px; width:auto;">
                        Take a Test (Attempt <%= attempts + 1 %>/2)
                    </a>
                <% } else { %>
                    <div style="background-color: #fadbd8; color: #721c24; padding: 15px; border-radius: 5px; border: 1px solid #f5c6cb; display: inline-block;">
                        <strong>Maximum attempts (2/2) reached.</strong><br>
                        <p style="font-size: 13px; margin-top:5px;">
                            Thank you for participating! Your highest score has been recorded.
                        </p>
                    </div>
                <% } %>
            </div>

        <% } else { %>
            <p>Empowering students through quality education and aptitude testing.</p>
            <div style="margin-top:20px;">
                <a href="register.jsp" class="btn-primary" style="padding: 10px 30px; width:auto;">Get Started</a>
            </div>
        <% } %>
    </div>

    <h2 style="text-align:center; margin-top:40px; color:#2c3e50;">Our Course Collection</h2>
    <div class="course-container">
        <div class="card">
            <h3>Java Full Stack</h3>
            <p>Master Core Java, Servlets, JSP and Oracle Database.</p>
            <button class="btn-primary" style="padding:8px; font-size:12px;">Enroll Now</button>
        </div>
        <div class="card">
            <h3>Web Development</h3>
            <p>Create attractive UIs using modern CSS and Javascript.</p>
            <button class="btn-primary" style="padding:8px; font-size:12px;">Enroll Now</button>
        </div>
        <div class="card">
            <h3>Software Testing</h3>
            <p>Learn QA processes, Bug logging, and Test Strategies.</p>
            <button class="btn-primary" style="padding:8px; font-size:12px;">Enroll Now</button>
        </div>
    </div>

</body>
</html>