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
	<h2>Hello <%=request.getAttribute("username") %></h2>
	<hr>
	<h3><a href="<%=request.getContextPath()%>/success">Success</a></h3>
	<hr>
	<h3><a href="<%=request.getContextPath()%>/fail">Fail</a></h3>
	<hr>
</body>
</html>