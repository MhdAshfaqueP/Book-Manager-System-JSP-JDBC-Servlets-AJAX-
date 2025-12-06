<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Login Page</title>
        <style>
            body {
                font-family: Arial;
                background-color: #f4f4f4;
            }
            .login-box {
                width: 300px;
                margin: 100px auto;
                padding: 20px;
                background: #fff;
                border-radius: 8px;
                box-shadow: 0 0 10px gray;
            }
            input {
                width: 90%;
                padding: 10px;
                margin: 10px 0;
                border-radius: 4px;
                border: 1px solid #ccc;
            }
            button {
                width: 100%;
                padding: 10px;
                background: #4CAF50;
                color: white;
                border: none;
                border-radius: 4px;
            }
        </style>
    </head>
    <body>
        <div class="login-box">
            <h2>Login</h2>
            <form action="loginAction.jsp" method="post">
                <input type="text" name="username" placeholder="Enter Username"/><br>
                <input type="password" name="password" placeholder="Enter Password"/><br>
                <button type="submit">Login</button>
                <%
                    String msg = (String) session.getAttribute("msg");
                    if (msg != null && !msg.isEmpty()) {
                        out.println("<p>" + msg + "</p>");
                        session.setAttribute("msg", "");
                    }
                %>

            </form>
        </div>
    </body>
</html>
