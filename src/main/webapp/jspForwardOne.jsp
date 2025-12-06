<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<html>
<head>
<title>Index Page</title>
</head>
<body>
<h1>Processing Data...</h1>
<%
String userName = "sam";
int totalItems = 5;
request.setAttribute("username", userName);
request.setAttribute("itemCount", totalItems);
%>
<jsp:forward page="jspForwardOneResult.jsp">
<jsp:param name="pageTitle" value="Final Results"/>
</jsp:forward>
<p>This is some content after the forward, which will not be
displayed.</p>
</body>
</html>