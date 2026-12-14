<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ page isErrorPage="true" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Challenges</title>

    <!-- Bootstrap core CSS -->
    <link rel="stylesheet" href="<%=request.getContextPath() %>/css/bootstrap.min.css">
    <!-- Bootstrap Optional theme -->
    <link rel="stylesheet" href="<%=request.getContextPath() %>/css/bootstrap-theme.min.css">
    <!-- Custom styles -->
    <link href="<%=request.getContextPath() %>/css/theme_8XXXXXX.css" rel="stylesheet">
</head>
    <body>

      <div class="container">
        <div class="page-header">
			<h1>Oops something went wrong</h1>
		</div>
        <div class="row">
            <div class="col-xs-12">
                <h2>Description</h2>        
<% 
            if(exception != null) { %>	                  	
                <p><code><%=exception %></code></p>						
<% 
            }
%>		
            </div>
        </div>        
      </div><!-- /.container -->

    <!-- JavaScript files -->
    <script src="<%=request.getContextPath() %>/js/jquery.min.js"></script>
    <script src="<%=request.getContextPath() %>/js/bootstrap.min.js"></script>	
  </body>
</html>