<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page errorPage="appError.jsp" %>
<%@ page import="Servlets.*" %>
<%@ include file="authentication_guard.jsp" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Home</title>

    <!-- Bootstrap core CSS -->
    <link rel="stylesheet" href="<%=request.getContextPath() %>/css/bootstrap.min.css">
    <!-- Bootstrap Optional theme -->
    <link rel="stylesheet" href="<%=request.getContextPath() %>/css/bootstrap-theme.min.css">
    <!-- Custom styles -->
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
                <li class="active"><a href="home.jsp">Home</a></li>
                <li><a href="events.jsp">Events</a></li>
                <li><a href="challenges.jsp">Challenges</a></li>
                <li><a href="opportunities.jsp">Opportunities</a></li>
            </ul>

            <div class="navbar-right" style="margin-right: 15px;">
<%
    User navUser = (User) session.getAttribute("authenticated_user");
%>
                <p class="navbar-text" style="display: inline-block; margin-right: 10px;">
                    <span class="glyphicon glyphicon-user"></span> Signed in as <b><%= navUser.getUsername() %></b>
                </p>
                <a href="logout.jsp" class="btn btn-default navbar-btn">
                    <span class="glyphicon glyphicon-log-out"></span> Sign out
                </a>
            </div>

        </div>
    </nav>

    <div class="container text-center" style="margin-top: 120px;">

        <div class="row">
            <div class="col-xs-12">
                <h2>Explore</h2>
                <div class="btn-group btn-group-lg" role="group" style="margin: 20px 0;">
                    <a href="events.jsp" class="btn btn-primary">Events</a>
                    <a href="challenges.jsp" class="btn btn-primary">Challenges</a>
                    <a href="opportunities.jsp" class="btn btn-primary">Opportunities</a>
                </div>
            </div>
        </div>

    </div>

    <!-- Bootstrap core JavaScript -->
    <script src="<%=request.getContextPath() %>/js/jquery.min.js"></script>
    <script src="<%=request.getContextPath() %>/js/bootstrap.min.js"></script>
</body>
</html>