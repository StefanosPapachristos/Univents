<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="Servlets.*" %>
<%@ include file="authentication_guard.jsp" %>

<%
    request.setCharacterEncoding("UTF-8");

    try {
        User loggedUser = (User) session.getAttribute("authenticated_user");
        String eventIdParam = request.getParameter("event_id");
        String returnPage = request.getParameter("return_page");

        if (returnPage == null || returnPage.trim().isEmpty()) {
            returnPage = "calendar.jsp";
        }

        if (loggedUser == null) {
            out.println("ERROR: loggedUser is null");
            return;
        }

        if (loggedUser.getId() == 0) {
            out.println("ERROR: Το ID του χρήστη στο session είναι 0! Κάνε Sign out και ξανά Login (και έλεγξε ότι ανέβασες το νέο UserDAO.class).");
            return;
        }

        if (eventIdParam == null || eventIdParam.trim().isEmpty()) {
            out.println("ERROR: Δεν ήρθε event_id από τη φόρμα.");
            return;
        }

        int eventId = Integer.parseInt(eventIdParam);
        BookmarkDAO bDao = new BookmarkDAO();

        if (bDao.isBookmarked(loggedUser.getId(), eventId)) {
            bDao.removeBookmark(loggedUser.getId(), eventId);
        } else {
            bDao.addBookmark(loggedUser.getId(), eventId);
        }

        response.sendRedirect(returnPage);
        return;

    } catch (Exception e) {
        out.println("<h3>Σφάλμα στο calendarController.jsp:</h3>");
        out.println("<pre>" + e.toString() + "</pre>");
    }
%>