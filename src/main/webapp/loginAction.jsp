<%@page import="java.sql.*"%>
<%
    String uname = request.getParameter("username");
    String pass = request.getParameter("password");

    boolean validUser = false;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/book?useSSL=false", "root", "8088");

        String sql = "SELECT * FROM login WHERE username=? AND password=?";
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setString(1, uname);
        ps.setString(2, pass);

        ResultSet rs = ps.executeQuery();
        if(rs.next()) {
            validUser = true;
        }

        rs.close();
        ps.close();
        con.close();
    } catch(Exception e) {
        out.println("Error: " + e.getMessage());
    }

    if(validUser) {
        session.setAttribute("user", uname);
      session.setAttribute("msg", "");
      response.sendRedirect("book_reg.jsp");
    
    } else {
    session.setAttribute("msg", "Invalid user...");
      response.sendRedirect("login.jsp");
    }
%>
