<jsp:useBean id="obj" class="shop.User"/>
<jsp:setProperty name="obj" property="*" />
<%
    String userId = obj.getUserId();
    String phone = obj.getPhone();
    String address = obj.getAddress();
    String name=obj.getName();



%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Processed User</title>
</head>
<body>
    <h1>User Information</h1>
    <p>Username: <%= userId %></p>
    <p>Phone number: <%= phone %></p>
     <p>address: <%= address %></p>
        <p>name: <%= name %></p>
</body>
</html>