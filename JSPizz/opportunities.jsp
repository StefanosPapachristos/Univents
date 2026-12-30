<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page errorPage="appError.jsp" %>
<%@ page import="java.util.List, java.text.SimpleDateFormat, Servlets.*" %>
<%@ include file="authentication_guard.jsp" %>

<%
    User loggedUser = (User) session.getAttribute("authenticated_user");
    EventDAO eventDAO = new EventDAO();
    BookmarkDAO bookmarkDAO = new BookmarkDAO();
    List<Event> events = eventDAO.getEventsByType("volunteering");
    SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Opportunities</title>

    <link rel="stylesheet" href="<%=request.getContextPath() %>/css/bootstrap.min.css">
    <link rel="stylesheet" href="<%=request.getContextPath() %>/css/bootstrap-theme.min.css">
    <link href="<%=request.getContextPath() %>/css/theme_8XXXXXX.css" rel="stylesheet">
</head>

<body>

    <!-- Fixed horizontal navbar -->
    <nav class="navbar navbar-inverse navbar-fixed-top">
        <div class="container-fluid">

            <div class="navbar-header">
                <a href="calendar.jsp" class="btn btn-default navbar-btn" style="margin-left: 15px;">
                    <span class="glyphicon glyphicon-calendar"></span> Calendar
                </a>
            </div>

            <ul class="nav navbar-nav">
                <li><a href="home.jsp">Home</a></li>
                <li><a href="events.jsp">Events</a></li>
                <li><a href="challenges.jsp">Challenges</a></li>
                <li class="active"  ><a href="opportunities.jsp">Opportunities</a></li>
            </ul>

            <div class="navbar-right" style="margin-right: 15px;">
                <p class="navbar-text" style="margin: 0; padding-top: 8px;">
                    Signed in as <strong><%= loggedUser.getUsername() %></strong>
                </p>
                <a href="logout.jsp" class="btn btn-default navbar-btn">
                    <span class="glyphicon glyphicon-log-out"></span> Sign out
                </a>
            </div>

        </div>
    </nav>

    <!-- Events Feed -->
    <div class="container" style="margin-top: 80px; max-width: 650px;">

        <div class="page-header text-center">
            <h1>Upcoming Events</h1>
        </div>

        <%
            for (Event ev : events) {
                boolean saved = bookmarkDAO.isBookmarked(loggedUser.getId(), ev.getEventId());
        %>
        <div class="panel panel-default">
            <div class="panel-heading">
                <h3 class="panel-title" style="font-weight: bold;"><%= ev.getName() %></h3>
                <small class="text-muted">
                    <span class="glyphicon glyphicon-time"></span> <%= sdf.format(ev.getEventDate()) %>
                    <% if (ev.getLocation() != null && !ev.getLocation().trim().isEmpty()) { %>
                        | <span class="glyphicon glyphicon-map-marker"></span> <%= ev.getLocation() %>
                    <% } %>
                </small>
            </div>
            <div class="panel-body">
                <p><%= ev.getDescription() %></p>
                <% if (ev.getOrganizerSocialMedia() != null && !ev.getOrganizerSocialMedia().trim().isEmpty()) { %>
                    <p class="text-muted">
                        <span class="glyphicon glyphicon-link"></span>
                        <%= ev.getOrganizerName() != null ? ev.getOrganizerName() + ":" : "" %>
                        <a href="<%= ev.getOrganizerSocialMedia() %>" target="_blank"><%= ev.getOrganizerSocialMedia() %></a>
                    </p>
                <% } %>
            </div>
            <jsp:include page="commentsSection.jsp">
                <jsp:param name="cardEventId" value="<%= String.valueOf(ev.getEventId()) %>"/>
                <jsp:param name="returnPage" value="opportunities.jsp"/>
                <jsp:param name="saved" value="<%= String.valueOf(saved) %>"/>
            </jsp:include>
        </div>
        <% } %>

    </div>

    <script src="<%=request.getContextPath() %>/js/jquery.min.js"></script>
    <script src="<%=request.getContextPath() %>/js/bootstrap.min.js"></script>
</body>
</html>