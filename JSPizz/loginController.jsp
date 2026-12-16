<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page errorPage="appError.jsp" %>
<%@ page import="Servlets.*"%>

<%
    request.setCharacterEncoding("UTF-8");
    String username = request.getParameter("username");
    String password = request.getParameter("password");

    UserDAO uDao = new UserDAO();

    try {
        User user = uDao.authenticate(username, password);

        session.setAttribute("authenticated_user", user);
        response.sendRedirect("home.jsp");
    
    } catch (Exception e) {
        request.setAttribute("error_message", "Wrong username or password");
%>    <jsp:forward page="login.jsp"
    }

%>

<jsp:forward page="login.jsp" />