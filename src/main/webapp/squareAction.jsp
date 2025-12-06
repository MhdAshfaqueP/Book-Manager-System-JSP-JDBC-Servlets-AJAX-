<%
    String no=request.getParameter("txtNo");
    int d=Integer.parseInt(no);
    int h=d*d;
    out.println("<b>"+h+"</b>");
    session.setAttribute("data", no);
    session.setAttribute("result", h);
    response.sendRedirect("Square.jsp");
%>