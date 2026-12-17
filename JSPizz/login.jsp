<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page errorPage="appError.jsp" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Login</title>

    <!-- Bootstrap core CSS -->
    <link rel="stylesheet" href="<%=request.getContextPath() %>/css/bootstrap.min.css">
    <!-- Bootstrap Optional theme -->
    <link rel="stylesheet" href="<%=request.getContextPath() %>/css/bootstrap-theme.min.css">
    <!-- Custom styles -->
    <link href="<%=request.getContextPath() %>/css/theme_8XXXXXX.css" rel="stylesheet">

    <style>
        /* Κεντράρισμα ακριβώς στη μέση της οθόνης */
        html, body {
            height: 100%;
            margin: 0;
            background-color: #f7f7f7;
        }
        .center-wrapper {
            display: flex;
            align-items: center;
            justify-content: center;
            min-height: 100vh;
            padding: 15px;
        }
        .login-card {
            width: 100%;
            max-width: 400px;
            background: #ffffff;
            border-radius: 8px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.15);
            border: 1px solid #e3e3e3;
            padding: 30px;
        }
    </style>
</head>

<body>
<%
	if (request.getAttribute("error_message") != null) {
%>
						<div class="alert alert-danger">
							<%=(String)request.getAttribute("error_message") %>
						</div>

<% } %>
<%
	if (request.getAttribute("success_message") != null) {
%>
		<div class="alert alert-success">
			<%=(String)request.getAttribute("success_message") %>
		</div>
<% } %>
    <div class="center-wrapper">  ← αυτό υπάρχει ήδη, μένει όπως είναι
    <div class="center-wrapper">
        <div class="login-card">

            <h2 class="text-center" style="margin-top: 0; margin-bottom: 25px; font-weight: bold; color: #333;">
                Σύνδεση
            </h2>

            <!-- Φόρμα Login -->
            <form class="form-signin" method="POST" action="<%=request.getContextPath() %>/JSPizz/loginController.jsp"></form>

                <!-- Username -->
                <div class="form-group">
                    <label for="username">Username</label>
                    <div class="input-group">
                        <span class="input-group-addon"><i class="glyphicon glyphicon-user"></i></span>
                        <input type="text" name="username" id="username" class="form-control" placeholder="Εισάγετε username" required>
                    </div>
                </div>

                <!-- Password -->
                <div class="form-group">
                    <label for="password">Password</label>
                    <div class="input-group">
                        <span class="input-group-addon"><i class="glyphicon glyphicon-lock"></i></span>
                        <input type="password" name="password" id="password" class="form-control" placeholder="Εισάγετε password" required>
                    </div>
                </div>

                <!-- Submit Button -->
                <div style="margin-top: 25px;">
                    <button type="submit" class="btn btn-primary btn-block btn-lg" style="font-size: 16px;">
                        <span class="glyphicon glyphicon-log-in"></span> Σύνδεση
                    </button>
                </div>

                <!-- Σύνδεσμος Εγγραφής -->
                <div class="text-center" style="margin-top: 20px;">
                   <a href="<%=request.getContextPath() %>/JSPizz/register.jsp" style="color: #337ab7; font-weight: 500; text-decoration: underline;"></a>
                        Δεν έχεις κάνει λογαριασμό;
                    </a>
                </div>

            </form>

        </div>
    </div>

    <!-- Bootstrap core JavaScript -->
    <script src="<%=request.getContextPath() %>/js/jquery.min.js"></script>
    <script src="<%=request.getContextPath() %>/js/bootstrap.min.js"></script>
</body>
</html>