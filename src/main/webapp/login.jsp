<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!-- 
  JSP Directive:
  - language="java" → JSP scripting uses Java
  - contentType → response type sent to browser
  - pageEncoding → character encoding
-->

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>EduApp | Login</title>

    <!-- Common CSS file used across the application -->
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <!-- ================= NAVBAR ================= -->
    <nav class="navbar">
        <div class="logo">EduApp</div>

        <div class="nav-links">
            <!-- Navigation links -->
            <a href="index.jsp">Home</a>
            <a href="register.jsp" class="btn-secondary">Register</a>
        </div>
    </nav>

    <!-- ================= LOGIN FORM CARD ================= -->
    <div class="main-wrapper">
        <div class="form-card">

            <!-- Form Heading -->
            <div class="form-header">
                <h2>Welcome Back</h2>
                <p>Login to continue your learning journey.</p>

                <!-- 
                   If LoginServlet redirects with ?error,
                   show an error message
                -->
                <% if(request.getParameter("error") != null) { %>
                    <p class="error-msg">
                        Invalid Email or Password!
                    </p>
                <% } %>
            </div>

            <!-- Login Form -->
            <form action="LoginServlet" method="post">
                
                <!-- Email Input -->
                <div class="input-field">
                    <label>Email Address</label>
                    <input type="email" 
                           name="email"
                           placeholder="Enter your registered email"
                           required>
                </div>

                <!-- Password Input -->
                <div class="input-field">
                    <label>Password</label>
                    <input type="password" 
                           name="password"
                           placeholder="Enter your password"
                           required>
                </div>

                <!-- Submit Button -->
                <button type="submit" class="btn-primary">
                    Login
                </button>

                <!-- Additional Options -->
            <div class="form-options">
             <a href="forgot_password.jsp" class="forgot-link">Forgot Password?</a>
            </div>
            </form>

            <!-- Footer -->
            <div class="form-footer">
                <p>
                    New here? 
                    <a href="register.jsp">Create an account</a>
                </p>
            </div>
        </div>
    </div>
</body>
</html>
