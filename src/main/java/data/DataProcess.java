package data;

import java.sql.SQLException;
import java.sql.*;
import java.util.ArrayList;

public class DataProcess {

    Connection con;
    ResultSet rs;
    PreparedStatement ps;

    private void makeConnection() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            System.out.println("Database connected 1");
            // String url = "jdbc:mysql://localhost:3306/book?useSSL=false";
            String url = "jdbc:mysql://localhost:3306/book?useSSL=false&allowPublicKeyRetrieval=true";

            String user = "root";
            String password = "8088";
            con = DriverManager.getConnection(url, user, password);
            System.out.println("Database connected");
        } catch (Exception e) {
            System.out.println("Database error" + e);
        }
    }

    public int insertionQuery(String bookid, String name, String author, int price, String year) {
        int flag = 0;
        try {
            makeConnection();
            ps = con.prepareStatement("INSERT INTO book_details (book_id, name, price, author, published_year) VALUES (?, ?, ?, ?, ?)");
            ps.setString(1, bookid);
            ps.setString(2, name);
            ps.setInt(3, price);
            ps.setString(4, author);
            ps.setString(5, year);
            ps.executeUpdate();
            ps.execute();
            con.close();
            ps.close();
            flag = 1;
        } catch (SQLException ex) {
            System.out.println(ex);
        }
        return flag;
    }

    public int insertionQueryWithProperty(User user) {
        int flag = 0;
        try {
            makeConnection();
            ps = con.prepareStatement("INSERT INTO book_details (book_id, name, price, author, published_year) VALUES (?, ?, ?, ?, ?)");
            ps.setString(1, user.getBookId());
            ps.setString(2, user.getName());
            ps.setInt(3, user.getPrice());
            ps.setString(4, user.getAuthor());
            ps.setString(5, user.getYear());
            ps.execute();
            con.close();
            ps.close();
            flag = 1;
        } catch (SQLException ex) {
            System.out.println(ex);
        }
        return flag;
    }

    public int deleteQuery(String bookId) {
        String sql = "DELETE FROM book_details WHERE book_id = ?";
        int flag = 0;

        try {
            makeConnection();
            ps = con.prepareStatement(sql);
            ps.setString(1, bookId);
            ps.executeUpdate();
            con.close();
            ps.close();
            flag = 1;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return flag;
    }
    
    public boolean deleteUser(String userId) {

        try {
            makeConnection();
            ps = con.prepareStatement("delete from user_register where id='" + userId + "' ");
            ps.executeUpdate();
            con.close();
            return true;
        } catch (SQLException ex) {
            System.out.println(ex);
            return false;
        }

    }
 


    public ArrayList<String> viewBooks() {
        ArrayList<String> books = new ArrayList<>();
        try {
            makeConnection();
            ps = con.prepareStatement("SELECT * FROM book_details");
            rs = ps.executeQuery();

            while (rs.next()) {

                books.add(rs.getString("book_id"));
                books.add(rs.getString("name"));
                books.add(String.valueOf(rs.getInt("price")));
                books.add(rs.getString("author"));
                books.add(rs.getString("published_year"));

            }
            con.close();
            ps.close();
            rs.close();
        } catch (SQLException ex) {
            System.out.println(ex);
        }
        return books;
    }

    public ArrayList<String> getBooks(String bookId) {
        ArrayList<String> books = new ArrayList<>();
        try {
            makeConnection();
            ps = con.prepareStatement("SELECT * FROM book_details where book_id=?");
            ps.setString(1, bookId);
            rs = ps.executeQuery();

            if (rs.next()) {

                books.add(rs.getString("book_id"));
                books.add(rs.getString("name"));
                books.add(String.valueOf(rs.getInt("price")));
                books.add(rs.getString("author"));
                books.add(rs.getString("published_year"));

            }
            con.close();
            ps.close();
            rs.close();
        } catch (SQLException ex) {
            System.out.println(ex);
        }
        return books;
    }

}
