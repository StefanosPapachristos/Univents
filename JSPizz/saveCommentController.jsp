<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page errorPage="appError.jsp" %>
<%@ page import="Servlets.*" %>
<%@ include file="authentication_guard.jsp" %>
<%
	request.setCharacterEncoding("UTF-8");

	User user = (User) session.getAttribute("authenticated_user");
	String commentText = request.getParameter("commentText");
	int eventId = Integer.parseInt(request.getParameter("eventId"));

	if (commentText == null || commentText.trim().length() == 0) {
		throw new Exception("Το σχόλιο δεν μπορεί να είναι κενό.");
	}

	Comment comment = new Comment(0, commentText.trim(), null, user.getId(), eventId, null);
	new CommentDAO().addComment(comment);

	response.sendRedirect("events.jsp");
%>
