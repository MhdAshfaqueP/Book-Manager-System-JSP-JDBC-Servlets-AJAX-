<jsp:useBean id="obj" class="data.DataProcess"/>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.*" %>
<%
    ArrayList<String> al=new ArrayList();
    al=obj.viewBooks();
%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Book Manager</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f6f9;
            margin: 20px;
        }

        h1 {
            text-align: center;
            color: #333;
            margin-bottom: 20px;
        }

        table {
            width: 90%;
            margin: auto;
            border-collapse: collapse;
            background-color: #fff;
            box-shadow: 0px 4px 8px rgba(0,0,0,0.1);
        }

        th, td {
            padding: 12px 15px;
            border-bottom: 1px solid #ddd;
            text-align: center;
        }

        th {
            background-color: #4CAF50;
            color: white;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        tr:nth-child(even) {
            background-color: #f9f9f9;
        }

        tr:nth-child(odd){
            background-color: #feeeee;
        }
        tr:hover {
            background-color: #e4e1f8;
            transition: 0.3s;
        }
    </style>
</head>
<body>
    <h1>Book Manager</h1>
    <table>
        <tr>
            <th>Book ID</th>
            <th>Title</th>
            <th>Price</th>
            <th>Author</th>
            <th>Year</th>
            <th></th>
            
        </tr>
        <%
            for(int i=0;i<al.size();i++)
            {
        %>
        <tr>
            <td><%=al.get(i)%></td>
            <td><%=al.get(i+1)%></td>
            <td><%=al.get(i+2)%></td>
            <td><%=al.get(i+3)%></td>
            <td><%=al.get(i+4)%></td>
            <td><a href="deleteAction.jsp?bookId=<%=al.get(i)%>">Delete</a></td>
        </tr>
        <%
            i=i+4;
            }
        %>
    </table>
</body>
</html>
