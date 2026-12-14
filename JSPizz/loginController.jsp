<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page errorPage="appError.jsp" %>

<%
    request.setCharacterEncoding("UTF-8");
    String username = request.getParameter("username");
    String password = request.getParameter("password");

    UserDAO uDao = new UserDAO();

    try {
        Student user = uDao.authenticate(username, password);

        if (user != null) {
            session.setAttribute("authenticated_user", user);
            response.sendRedirect("home.jsp");
            return;
        } else {
            request.setAttribute("error_message", "Wrong username or password");
        }
    } catch (Exception e) {
        request.setAttribute("error_message", e.getMessage());
    }
%>

<jsp:forward page="login.jsp" />