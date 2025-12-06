<jsp:useBean id="obj" class="data.DataProcess"/>
<%
    
    String id=request.getParameter("bookId"); 
    int f=obj.deleteQuery(id);
    out.println("<p style='color:red; margin:20% 33% 0%; font-size:40px;text-align:center'>Book deleted successfully!</p>");
    out.println("<p style='text-align:center;font-size:25px'><a href='ViewBooks.jsp'>Back</a></p>");
%>