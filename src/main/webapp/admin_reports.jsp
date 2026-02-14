<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.edu.eduapp.model.TestResult" %>
<%@ page import="java.text.SimpleDateFormat" %>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard - Student Reports</title>
    <link rel="stylesheet" type="text/css" href="css/style.css">
</head>
<body>

    <div class="report-container">
        
        <a href="LogoutServlet" class="logout-btn">Logout</a>
        <a href="index.jsp" class="btn-home">&larr; Back Home</a>
        
        <div class="clearfix"></div>
        
        <h2>Admin Dashboard: Comprehensive Student Reports</h2>
        <p>View registration details, captured test answers, and final scores.</p>

        <% 
           List<TestResult> results = (List<TestResult>) request.getAttribute("reportData");
           
           if (results != null && !results.isEmpty()) { 
               SimpleDateFormat sdf = new SimpleDateFormat("dd-MMM-yyyy HH:mm");
        %>

        <table>
            <thead>
                <tr>
                    <th class="col-id">ID</th>
                    <th class="col-name">Student Name</th>
                    <th class="col-email">Email</th>
                    
                    <th>Q1 (Struct)</th>
                    <th>Q2 (Bits)</th>
                    <th>Q3 (Kw)</th>
                    <th>Q4 (Batch)</th>
                    <th>Q5 (All)</th>
                    
                    <th class="col-score">Score</th>
                    <th class="col-disc">Discount</th>
                    <th class="col-date">Date</th>
                </tr>
            </thead>
            <tbody>
                <% for (TestResult res : results) { %>
                <tr>
                    <td><%= res.getResultId() %></td>
                    <td><%= res.getStudent().getFirstName() %> <%= res.getStudent().getLastName() %></td>
                    <td><%= res.getStudent().getEmail() %></td>
                    
                    <td class="ans-cell"><%= res.getAns1() != null ? res.getAns1() : "-" %></td>
                    <td class="ans-cell"><%= res.getAns2() != null ? res.getAns2() : "-" %></td>
                    <td class="ans-cell"><%= res.getAns3() != null ? res.getAns3() : "-" %></td>
                    <td class="ans-cell"><%= res.getAns4() != null ? res.getAns4() : "-" %></td>
                    <td class="ans-cell"><%= res.getAns5() != null ? res.getAns5() : "-" %></td>
                    
                    <td>
                        <span class="<%= res.getScorePercent() >= 60 ? "score-green" : "score-red" %>">
                            <%= res.getScorePercent() %>%
                        </span>
                    </td>
                    
                    <td class="discount-cell">
                        <%= res.getDiscountPercent() %>%
                    </td>
                    
                    <td><%= sdf.format(res.getTestDate()) %></td>
                </tr>
                <% } %>
            </tbody>
        </table>

        <% } else { %>
            
            <div class="empty-state">
                <h3>No Reports Found</h3>
                <p>No students have submitted the test yet.</p>
            </div>

        <% } %>
    </div>

</body>
</html>