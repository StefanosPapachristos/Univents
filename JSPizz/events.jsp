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
    <title>Events</title>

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
                <a href="#" class="btn btn-default navbar-btn" style="margin-left: 15px;">
                    <span class="glyphicon glyphicon-calendar"></span> Calendar
                </a>
            </div>

            <ul class="nav navbar-nav">
                <li><a href="home.jsp">Home</a></li>
                <li class="active"><a href="events.jsp">Events</a></li>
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

    <!-- Events Feed -->
    <div class="container" style="margin-top: 80px; max-width: 650px;">

        <div class="page-header text-center">
            <h1>Upcoming Events</h1>
        </div>

        <!-- Event Card 1: Panathenea -->
        <div class="panel panel-default">
            <div class="panel-heading">
                <h3 class="panel-title" style="font-weight: bold;">Panathenea</h3>
                <small class="text-muted"><span class="glyphicon glyphicon-time"></span> 18/05/2026</small>
            </div>
            <div class="panel-body">
                <p>Το ετήσιο πολιτιστικό και αθλητικό φεστιβάλ με διαγωνισμούς, εκθέσεις και live performances στο κέντρο της Αθήνας.</p>
            </div>
            <div class="panel-footer">
                <button type="button" class="btn btn-default btn-sm">
                    <span class="glyphicon glyphicon-heart"></span> Like
                </button>
                <button type="button" class="btn btn-default btn-sm">
                    <span class="glyphicon glyphicon-comment"></span> View Comments (12)
                </button>
                <button type="button" class="btn btn-default btn-sm">
                    <span class="glyphicon glyphicon-pencil"></span> Add Comment
                </button>
            </div>
        </div>

        <!-- Event Card 2: TechBiz -->
        <div class="panel panel-default">
            <div class="panel-heading">
                <h3 class="panel-title" style="font-weight: bold;">TechBiz</h3>
                <small class="text-muted"><span class="glyphicon glyphicon-time"></span> 24/09/2026</small>
            </div>
            <div class="panel-body">
                <p>Συνέδριο καινοτομίας και επιχειρηματικότητας. Γνωρίστε startups, επενδυτές και τις τελευταίες τεχνολογικές τάσεις.</p>
            </div>
            <div class="panel-footer">
                <button type="button" class="btn btn-default btn-sm">
                    <span class="glyphicon glyphicon-heart"></span> Like
                </button>
                <button type="button" class="btn btn-default btn-sm">
                    <span class="glyphicon glyphicon-comment"></span> View Comments (8)
                </button>
                <button type="button" class="btn btn-default btn-sm">
                    <span class="glyphicon glyphicon-pencil"></span> Add Comment
                </button>
            </div>
        </div>

    </div>

    <!-- JavaScript files -->
    <script src="<%=request.getContextPath() %>/js/jquery.min.js"></script>
    <script src="<%=request.getContextPath() %>/js/bootstrap.min.js"></script>
</body>
</html>