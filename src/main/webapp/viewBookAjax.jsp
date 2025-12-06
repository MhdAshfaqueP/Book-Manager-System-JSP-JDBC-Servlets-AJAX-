<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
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
        
        caption{
            padding: 0px 0px 10px 0px;
        }
    </style>
    <script>

        function deleteUser(userId, row) {
            var xhr = new XMLHttpRequest();
            xhr.open("POST", "deleteUserAction.jsp", true);
            xhr.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");
            xhr.onreadystatechange = function() {
                if (xhr.readyState === 4 && xhr.status === 200) {
                    if (xhr.responseText.trim() === "success") {
                        row.parentNode.parentNode.remove();
                    } else {
                        alert("Failed to delete user."); 
                    }
                }
            };
            xhr.send("userId=" + encodeURIComponent(userId));
        }

    </script>
</head>
<jsp:useBean id="db" class="data.DataProcess"/>
<body>
    <table>
        <caption>View All User</caption>
        <thead>
            <tr>
                <th>Book Id</th>
                <th>Name</th>
                <th>Price</th>
                <th>Author</th>
                <th>Year</th>
                <th>Remove</th>
            </tr>
        </thead>
        <tbody>
        <%
            java.util.ArrayList al = db.viewBooks();
            for (int i = 0; i < al.size(); i += 5) {
        %>
            <tr>
                <td><%= al.get(i) %></td>
                <td><%= al.get(i + 1) %></td>
                <td><%= al.get(i + 2) %></td>
                <td><%= al.get(i + 3) %></td>
                <td><%= al.get(i + 4) %></td>
                <td><button class="delete-btn" onclick="deleteUser('<%= al.get(i) %>', this)">Delete</button></td>
            </tr>
        <%
            }
        %>
        </tbody>
    </table>
</body>
</html>