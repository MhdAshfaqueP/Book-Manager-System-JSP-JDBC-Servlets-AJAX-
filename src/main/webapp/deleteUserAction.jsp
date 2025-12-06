<jsp:useBean id="db" class="data.DataProcess"/>
<%
    String bookId = request.getParameter("userId"); // userId is actually bookId
    int result = db.deleteQuery(bookId);

    if (result == 1) {
        response.getWriter().write("success");
    } else {
        response.getWriter().write("error");
    }
%>
