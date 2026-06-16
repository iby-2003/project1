

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h1>Welcom to the Wild world!! - JSP Page</h1>
<hr>
<form action="<%=request.getContextPath()%>/home" method="POST">
	<label id="username">Username</label><br>
	<input type="text" name="username" ><br>
	<label id="password">Password</label><br>
	<input type="password" name="password"><br>
	<input type="submit" name="submit">
	
</form>
<p>
	Click <a href="<%=request.getContextPath()%>/home">here</a> to go to home page
</p>
</body>
</html>


<!-- 
implicit object
1. request
2. response
3. session
4. application
5. Page
 -->