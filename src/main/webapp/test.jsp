<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    // -------- SECURITY CHECK --------
    String user = (String) session.getAttribute("userName");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    Integer attemptsObj = (Integer) session.getAttribute("userAttempts");
    int attempts = (attemptsObj != null) ? attemptsObj : 0;

    if (attempts >= 2) {
        response.sendRedirect("index.jsp?error=max_attempts");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>EduApp | Aptitude Test</title>
    <link rel="stylesheet" href="css/style.css">
</head>

<body>

<!-- NAVBAR -->
<nav class="navbar">
    <div class="logo">EduApp</div>
    <div class="nav-links">
        <a href="index.jsp">Home</a>
        <span class="welcome-text">
            Candidate: <b><%= user %></b>
        </span>
        <a href="logout.jsp">Logout</a>
    </div>
</nav>

<!-- MAIN CONTENT -->
<div class="main-wrapper test-wrapper">

    <div class="form-card test-card">

        <div class="form-header">
            <h2>Aptitude Challenge</h2>

            <div style="background:#e8f8f5; color:#145a32; padding:10px; border-radius:5px; margin-top:10px;">
                <strong>Attempt <%= attempts + 1 %> of 2</strong>
            </div>

            <p style="margin-top:10px; color:#555;">
                All questions are compulsory.
            </p>
        </div>

        <form action="SubmitTestServlet" method="post">

            <div class="test-question">
                <p><b>1. Which testing is also known as white-box testing?</b></p>
                <input type="radio" name="q1" value="Structural testing" required> Structural testing<br>
                <input type="radio" name="q1" value="Error guessing technique"> Error guessing technique<br>
                <input type="radio" name="q1" value="Design based testing"> Design based testing<br>
                <input type="radio" name="q1" value="None"> None
            </div>

            <div class="test-question">
                <p><b>2. What is the size of float and double in Java?</b></p>
                <input type="radio" name="q2" value="64 and 32" required> 64 and 32<br>
                <input type="radio" name="q2" value="32 and 32"> 32 and 32<br>
                <input type="radio" name="q2" value="32 and 64"> 32 and 64<br>
                <input type="radio" name="q2" value="64 and 64"> 64 and 64
            </div>

            <div class="test-question">
                <p><b>3. Which keyword prevents modification of variables in C?</b></p>
                <input type="radio" name="q3" value="immutable" required> immutable<br>
                <input type="radio" name="q3" value="mutable"> mutable<br>
                <input type="radio" name="q3" value="const"> const<br>
                <input type="radio" name="q3" value="volatile"> volatile
            </div>

            <div class="test-question">
                <p><b>4. Identify the JDBC batch method:</b></p>
                <input type="radio" name="q4" value="Remove()" required> Remove()<br>
                <input type="radio" name="q4" value="Deletebatch()"> Deletebatch()<br>
                <input type="radio" name="q4" value="Setbatch()"> Setbatch()<br>
                <input type="radio" name="q4" value="Addbatch()"> Addbatch()
            </div>

            <div class="test-question">
                <p><b>5. Which technologies are used with ASP.NET?</b></p>
                <input type="radio" name="q5" value="CSS" required> CSS<br>
                <input type="radio" name="q5" value="Javascript"> Javascript<br>
                <input type="radio" name="q5" value="Ajax"> Ajax<br>
                <input type="radio" name="q5" value="All"> All
            </div>

            <button type="submit" class="btn-primary" style="margin-top:20px;">
                Submit Exam
            </button>

            <a href="index.jsp" class="btn-cancel">
                Cancel Test
            </a>

        </form>

    </div>
</div>

</body>
</html>
