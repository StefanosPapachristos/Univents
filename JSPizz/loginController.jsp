<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="Servlets.*" %>
<%@ page errorPage="appError.jsp" %>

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
        request.setAttribute("error_message", e.getMessage());
%>
        <jsp:forward page="login.jsp" />
<%
    }
%>