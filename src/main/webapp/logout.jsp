<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // 1. Clear all session data (Username, Role, etc.)
    session.invalidate(); 

    // 2. Redirect the user to the login page
    response.sendRedirect("login.jsp");
%>