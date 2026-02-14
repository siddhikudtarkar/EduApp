<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String user = (String) session.getAttribute("userName");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    Integer score = (Integer) session.getAttribute("lastScore");
    Integer discount = (Integer) session.getAttribute("lastDiscount");
    
    if (score == null) {
        response.sendRedirect("index.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>EduApp | Test Results</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <nav class="navbar">
        <div class="logo">EduApp</div>
        <div class="nav-links">
            <a href="index.jsp">Home</a>
            <a href="logout.jsp" style="color: #e74c3c;">Logout</a>
        </div>
    </nav>

    <div class="result-wrapper">
        <div class="result-card-custom">
            
            <% if (score == 100) { %>
                <span class="status-badge badge-success">Perfect Score</span>
                <span class="big-emoji">🥳</span>
                <h2>Outstanding, <%= user %>!</h2>
            <% } else if (score >= 60) { %>
                <span class="status-badge badge-success">Passed</span>
                <span class="big-emoji">😎</span>
                <h2>Great Work, <%= user %>!</h2>
            <% } else if (score >= 40) { %>
                <span class="status-badge badge-success">Qualified</span>
                <span class="big-emoji">🙂</span>
                <h2>Good Effort, <%= user %>!</h2>
            <% } else { %>
                <span class="status-badge badge-fail">Keep Practicing</span>
                <span class="big-emoji">😕</span>
                <h2>Try Again, <%= user %>!</h2>
            <% } %>

            <div class="score-display"><%= score %>%</div>
            <p style="color: #7f8c8d;">Aptitude Assessment Completed</p>

            <% if (discount > 0) { %>
                <div class="discount-container">
                    <h4><%= discount %>% Discount Unlocked!</h4>
                    <p>Use this reward for any course enrollment.</p>
                </div>
            <% } else { %>
                <div style="margin: 25px 0; color: #e74c3c; font-weight: 600;">
                    Score 40% or more to unlock rewards!
                </div>
            <% } %>

            <a href="index.jsp" class="btn-primary" style="display:inline-block; text-decoration:none; width: auto; padding: 12px 40px;">
                Return to Dashboard
            </a>
        </div>
    </div>
</body>
</html>