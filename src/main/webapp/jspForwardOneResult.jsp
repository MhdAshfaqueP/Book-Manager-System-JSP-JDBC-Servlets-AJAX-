<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<html>
<head>
<title>${param.pageTitle}</title>
</head>
<body>
<h1>${param.pageTitle}</h1>
<p>Hello, ${requestScope.username}!</p>
<p>You have ${requestScope.itemCount} items in your cart.</p>
</body>
</html>