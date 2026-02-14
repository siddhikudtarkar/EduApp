<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>EduApp | Create Account</title>
    <link rel="stylesheet" href="css/style.css">
    <script src="js/validation.js"></script>
</head>
<body>
    <nav class="navbar">
        <div class="logo">EduApp</div>
        <div class="nav-links">
            <a href="index.jsp">Home</a>
            <a href="login.jsp" class="btn-secondary">Login</a>
        </div>
    </nav>

    <div class="main-wrapper">
        <div class="form-card">
            <div class="form-header">
                <h2>Join the Challenge</h2>
                <p>Register to start your Test and earn discounts!</p>
                <% 
                   String error = request.getParameter("error");
                    if("exists".equals(error)) { 
                 %>
               <p style="color: #e74c3c; font-weight: bold; background: #fadbd8; padding: 10px; border-radius: 5px;">
               This Email or Mobile Number is already registered!
               </p>
               <% } %>
            </div>

            <form action="RegisterServlet" method="post" onsubmit="return validateForm()">
               <div class="input-group">
               <div class="input-field">
               <input type="text" name="fname" placeholder="First Name" required>
               </div>

                <div class="input-field">
                 <input type="text" name="lname" placeholder="Last Name" required>
                </div>
                 </div>


                <div class="input-field">
                    <label>Email(This will be your Username)</label>
                    <input type="email" name="email" id="email" placeholder="email@example.com" required>
                </div>

                <div class="input-field">
                    <label>Mobile Number</label>
                    <input type="text" name="mobile" id="mobile" placeholder="10-digit number" required>
                </div>

                <div class="input-field">
                    <label>Password</label>
                    <input type="password" name="password" placeholder="Create a strong password" required>
                </div>

                <button type="submit" class="btn-primary">
                           Create Student Account
                </button>

            </form>

            <div class="form-footer">
                <p>Already have an account? <a href="login.jsp">Login here</a></p>
            </div>
        </div>
    </div>
</body>
</html>