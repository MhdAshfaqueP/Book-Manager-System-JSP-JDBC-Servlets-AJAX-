<%@ page import="java.util.ArrayList" %>
<%@ page import="jakarta.servlet.http.HttpSession" %>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Search Page</title>
        <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f2f2f2;
            text-align: center;
            margin-top: 100px;
        }
        form {
            background-color: white;
            display: inline-block;
            padding: 20px;
            border: 1px solid #ccc;
            border-radius: 8px;
        }
        input {
            padding: 5px;
            margin: 10px;
        }
        button {
            padding: 6px 12px;
            background-color: #4CAF50;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
        button:hover {
            background-color: #45a049;
        }
        .c1 {
            margin-top: 20px;
        }
        .result-area {
            margin-top: 60px;
        }
    </style>
    </head>
    <body>
        <form action="SearchBookIdController" method="post">
        <div class="c1">
            <label for="bookId">Book ID :</label>
            <input id="bookId" name="bookId" type="text" placeholder="Enter the book id.." />
            <button name="searchbtn" id="searchbtn">Search</button>
        </div>
        </form>
        <div class="result-area">
        <%
            if (session != null) {
                ArrayList<String> details = (ArrayList<String>) session.getAttribute("details");
                if (details != null) {
                    if (!details.isEmpty()) {
        %>
                        <div class="r1">
                            <h3>Book Details</h3>
                            <p><b>ID:</b> <%= details.get(0) %></p>
                            <p><b>Name:</b> <%= details.get(1) %></p>
                            <p><b>Price:</b> <%= details.get(2) %></p>
                            <p><b>Author:</b> <%= details.get(3) %></p>
                            <p><b>Published Year:</b> <%= details.get(4) %></p>
                            
                        </div>
        <%
                    } else {
        %>
                        <p class="r2">No book found with this ID</p>
        <%
                    }
                }
            }
        %>
    </div>

</body>
</html>