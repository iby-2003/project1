<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<h1>This response is from servlet jbp</h1>
	<hr>
	<h2>the username and password are correct</h2>
	<h3>Username: <%=request.getAttribute("username") %></h3>
	<h3>Password: <%=request.getAttribute("password") %></h3>
	<hr>
	<p> <a href="<%=request.getContextPath()%>">logout</a> </p>
</body>
</html>