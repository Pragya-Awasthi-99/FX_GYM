<%@ page import="java.sql.*" %>

<%
    String name = request.getParameter("name");
    String email = request.getParameter("email");
    String message = request.getParameter("message");

    boolean success = false;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/gymdb", "root", "khushi");
        System.out.println("Connection successful.");
        String query = "INSERT INTO user_query (name, email, message) VALUES (?, ?, ?)";
        PreparedStatement pst = con.prepareStatement(query);
        pst.setString(1, name);
        pst.setString(2, email);
        pst.setString(3, message);

        int rows = pst.executeUpdate();

        if (rows > 0) {
            success = true;
        }

        con.close();
    } catch (Exception e) {
        success = false;
    }
    String resultMessage = success ? "Query sent successfully!" : "Failed to send query.";
%>
<!DOCTYPE html>
<html>
    <head>
        <title>Contact Submission</title>
<script>
        const message = "<%= resultMessage %>";
        alert(message);
        // window.location.href = "index.jsp#contact";
        window.history.back();
    </script>
</head>
</html>