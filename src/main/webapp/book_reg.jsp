<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Registration Page</title>

    <style>
        body {
            font-family: "Poppins", Arial, sans-serif;
            background: linear-gradient(135deg, #f3f5ff, #fff0f4);
            margin: 0;
            padding: 0;
        }

        h1 {
            font-size: 42px;
            color: white;
            text-align: center;
            padding: 25px 0;
            margin: 0;
            background: linear-gradient(90deg, #ff8ba0, #ffb5c2);
            box-shadow: 0 4px 12px rgba(0,0,0,0.15);
        }

        /* Form container */
        .form-card {
            width: 450px;
            margin: 40px auto;
            background: #ffffffdd;
            padding: 30px 35px;
            border-radius: 12px;
            backdrop-filter: blur(8px);
            box-shadow: 0 8px 20px rgba(0,0,0,0.12);
        }

        .field {
            margin-bottom: 18px;
            text-align: left;
        }

        label {
            font-weight: 600;
            display: block;
            margin-bottom: 6px;
            color: #333;
        }

        input[type="text"] {
            width: 100%;
            padding: 12px;
            border-radius: 6px;
            border: 1px solid #ccc;
            font-size: 16px;
            box-sizing: border-box;
            transition: 0.2s ease;
        }

        input[type="text"]:focus {
            border-color: #ff8ca6;
            box-shadow: 0 0 6px rgba(255, 140, 166, 0.5);
            outline: none;
        }

        /* Buttons */
        .btn {
            width: 100%;
            padding: 14px;
            font-size: 18px;
            border: none;
            border-radius: 8px;
            margin-top: 10px;
            cursor: pointer;
            font-weight: 600;
            transition: 0.25s ease;
            box-shadow: 0 4px 10px rgba(0,0,0,0.15);
        }

        .btn.insert {
            background: #28c76f;
            color: white;
        }

        .btn.insert:hover {
            background: #20a85b;
        }

        .btn.view {
            background: #4a68d4;
            color: white;
        }

        .btn.view:hover {
            background: #354db3;
        }

        .btn.search {
            background: #ff9f43;
            color: white;
        }

        .btn.search:hover {
            background: #e68b35;
        }

        /* Success message */
        .msg {
            text-align: center;
            color: green;
            font-size: 20px;
            margin-top: 20px;
        }

    </style>
</head>

<body>

<%
    String message = (String) session.getAttribute("msg");
    if (message != null) {
%>
    <p class="msg"><%= message %></p>
<%
        session.removeAttribute("msg");
    }
%>

<h1>Book Manager</h1>

<!-- Insert Form -->
<div class="form-card">
    <form action="reg_action.jsp" method="post">

        <div class="field">
            <label>Book ID</label>
            <input type="text" name="bookId" placeholder="Enter Book ID">
        </div>

        <div class="field">
            <label>Book Name</label>
            <input type="text" name="bookName" placeholder="Enter Book Name">
        </div>

        <div class="field">
            <label>Price</label>
            <input type="text" name="bookPrice" placeholder="Enter Book Price">
        </div>

        <div class="field">
            <label>Author</label>
            <input type="text" name="bookAuthor" placeholder="Enter Author Name">
        </div>

        <div class="field">
            <label>Year</label>
            <input type="text" name="bookYear" placeholder="Enter Published Year">
        </div>

        <button class="btn insert" type="submit">Insert</button>

    </form>

    <!-- View Button -->
    <form action="viewBookAjax.jsp" method="post">
        <button class="btn view" type="submit">View</button>
    </form>

    <!-- Search Button -->
    <form action="bookid.jsp" method="post">
        <button class="btn search" type="submit">Search</button>
    </form>

</div>

</body>
</html>
