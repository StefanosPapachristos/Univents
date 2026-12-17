<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page errorPage="appError.jsp" %>

<%--
    Logout page (Univents).
    Σβήνει το session και στέλνει τον χρήστη στο login με μήνυμα επιβεβαίωσης.
--%>
<%
    // Τέλος του session: φεύγει και το "authenticated_user" που έβαλε το loginController.jsp
    session.invalidate();

    // Το μήνυμα μπαίνει στο request (όχι στο session, που μόλις σβήστηκε)
    request.setAttribute("success_message", "Logged out successfully!");
%>

<%-- forward (όχι sendRedirect), για να διαβάσει το login.jsp το success_message --%>
<jsp:forward page="login.jsp" />