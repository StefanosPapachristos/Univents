<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page errorPage="appError.jsp" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Registration Form</title>

    <!-- Bootstrap core CSS -->
    <link rel="stylesheet" href="<%=request.getContextPath() %>/css/bootstrap.min.css">
    <!-- Bootstrap Optional theme -->
    <link rel="stylesheet" href="<%=request.getContextPath() %>/css/bootstrap-theme.min.css">
    <!-- Custom styles -->
    <link href="<%=request.getContextPath() %>/css/theme_8XXXXXX.css" rel="stylesheet">
</head>

<body>
<%
	if (request.getAttribute("error_message") != null) {
%>
		<div class="alert alert-danger">
			<%=(String)request.getAttribute("error_message") %>
		</div>
<%
	}
%>

    <div class="container theme-showcase" role="main" style="margin-top: 70px;">

        <div class="page-header">
            <h1>Registration Form</h1>
        </div>

        
        <div class="alert alert-warning text-center" role="alert" style="background-color: #fcf8e3; border-color: #faebcc; color: #8a6d3b;">
            Please fill in the following form to create an account.
        </div>

    
        <form class="form-horizontal" action="<%=request.getContextPath() %>/servlet/Servlets.RegisterHandler" method="POST">

            <!-- Name -->
            <div class="form-group">
                <label for="name" class="col-sm-4 control-label">Name</label>
                <div class="col-sm-5">
                    <input type="text" class="form-control" id="name" name="name" placeholder="your name">
                </div>
            </div>

            <!-- Surname -->
            <div class="form-group">
                <label for="surname" class="col-sm-4 control-label">Surname</label>
                <div class="col-sm-5">
                    <input type="text" class="form-control" id="surname" name="surname" placeholder="your surname">
                </div>
            </div>

            <!-- Email -->
            <div class="form-group">
                <label for="email" class="col-sm-4 control-label">Email</label>
                <div class="col-sm-5">
                    <input type="email" class="form-control" id="email" name="email" placeholder="your Email">
                </div>
            </div>

            <!-- Username -->
            <div class="form-group">
                <label for="username" class="col-sm-4 control-label">Username</label>
                <div class="col-sm-5">
                    <input type="text" class="form-control" id="username" name="username" placeholder="your username">
                </div>
            </div>

            <!-- Password -->
            <div class="form-group">
                <label for="password" class="col-sm-4 control-label">Password</label>
                <div class="col-sm-5">
                    <input type="password" class="form-control" id="password" name="password" placeholder="your Password">
                </div>
            </div>

            <!-- Confirm Password -->
            <div class="form-group">
                <label for="confirm" class="col-sm-4 control-label">Confirm</label>
                <div class="col-sm-5">
                    <input type="password" class="form-control" id="confirm" name="confirm" placeholder="confirm your password">
                </div>
            </div>


            <!-- Action Buttons -->
            <div class="form-group">
                <div class="col-sm-offset-4 col-sm-5">
                    <button type="submit" class="btn btn-default" style="font-weight: bold;">
                        <span class="glyphicon glyphicon-ok"></span> Submit
                    </button>
                    <button type="reset" class="btn btn-danger" style="margin-left: 5px;">
                        <span class="glyphicon glyphicon-remove"></span> Cancel
                    </button>
                </div>
            </div>

        </form>

    </div> 

    <!-- Bootstrap core JavaScript -->
    <script src="<%=request.getContextPath() %>/js/jquery.min.js"></script>
    <script src="<%=request.getContextPath() %>/js/bootstrap.min.js"></script>
</body>
</html>