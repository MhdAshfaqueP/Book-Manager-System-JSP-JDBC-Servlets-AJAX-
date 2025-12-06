<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Registration Page</title>
        <style>

            body{
                background-color: white;
            }
            .align{
                text-align: center;
            }
            .actions{
                padding: 20px;
                color: #660066;
                font-size: 50px;
                margin : 0px 10px;
                text-align: center;
            }

            .btn{
                background-color: #33cc00;
                color :#ffffff;
                font-size: 20px;
                padding: 15px 70px;
                margin: 10px 38%;
                border-radius: 15px;
            }
            
            .btn:hover{
                background-color: #4CAF50;
            }

            .field{
                padding: 10px 20%;
                font-size: 20px;
            }

            input[type="text"]{
                padding: 10px 12px;
                border-radius: 6px;
                border: 1px solid;
                font-size: 14px;
                outline: none;
            }
            h1{
                font-size: 45px;
                color: #ffffff  ;
                text-align: center;
                padding: 30px 0px;
                background-color: #8C4040;
            }
            
            
        </style>
    </head>
    <body>
         <% 
        String message = (String) request.getAttribute("msg");
        if (message != null) {
    %>
        <p style="text-align:center; color:green; font-size:22px; margin-top:20px;">
            <%= message %>
        </p>
    <%
            session.removeAttribute("msg");
        }
    %>
        <form action="BookController" method="post">
            <div>
                <h1>Book Servelet Manager</h1>
            </div>

            <div class="align">
                <div class="c">
                    <div class="field">
                        <label for="bookId">Book ID :</label>
                        <input id="bookId" name="bookId" type="text" placeholder="Enter the book id.." />
                    </div>
                </div>
                <div class="field">
                    <label for="bookName">Book Name :</label>
                    <input id="bookName" name="bookName" type="text" placeholder="Enter the book name.." />
                </div>

                <div class="field">
                    <label for="bookPrice">Price :</label>
                    <input id="bookPrice" name="bookPrice" type="text" placeholder="Enter the book price.." />
                </div>

                <div class="field">
                    <label for="bookAuthor">Author :</label>
                    <input id="bookAuthor" name="bookAuthor" type="text" placeholder="Enter the Author name.." />
                </div>

                <div class="field">
                    <label for="bookYear">Year :</label>
                    <input id="bookYear" name="bookYear" type="text" placeholder="Enter the published year.." />
                </div>
            </div>
            <div class="actions">
                <button class="btn insert" id="btnInsert" type="submit">Insert</button>
        </form>
        
        
        
        <form action="ViewController" method="post">

            <button class="btn view" id="btnView" type="submit">View</button>

        </form>
        

        <form action="bookid.jsp" method="post">

            <button class="btn search" id="btnSearch" type="submit">Search</button>
        </div>
        </form>
        
</body>
</html>