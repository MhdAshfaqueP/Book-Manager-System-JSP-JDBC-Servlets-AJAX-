<%@page import="java.util.ArrayList"%>
<jsp:useBean id="obj" class="data.DataProcess"/>

<%
    String id = request.getParameter("bookId");
    ArrayList<String> details = obj.getBooks(id);
%>

<style>
    .r1 {
        text-align: center;
        background-color: #ffffff;
        width: 40%;
        margin: 30px auto;
        padding: 20px;
        border: 1px solid #ccc;
        border-radius: 8px;
        box-shadow: 0 0 6px rgba(0,0,0,0.1);
        font-family: Arial, sans-serif;
    }
    .r1 h3 {
        color: #2e8b57;
    }
    .r1 p {
        margin: 6px 0;
        font-size: 16px;
    }
    .r2 {
        color: red;
        text-align: center;
        font-size: 20px;
        margin-top: 60px;
    }
</style>

<%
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
%>
