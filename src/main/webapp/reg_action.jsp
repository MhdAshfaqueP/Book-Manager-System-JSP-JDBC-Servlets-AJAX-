
<jsp:useBean id="obj" class="data.DataProcess"/>
<%
    String id = request.getParameter("bookId");
    String name = request.getParameter("bookName");
    String price = request.getParameter("bookPrice");
    int p = Integer.parseInt(price);
    String author = request.getParameter("bookAuthor");
    String year = request.getParameter("bookYear");

    int f = obj.insertionQuery(id, name, author, p, year);

    session.setAttribute("msg", "Book inserted successfully!"); 

    response.sendRedirect("book_reg.jsp");
%>
