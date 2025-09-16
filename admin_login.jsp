<%@ page import="java.sql.*" %>
<%@ page import="javax.servlet.http.*,javax.servlet.*" %>
<%@ include file="db.jsp" %>

<%
    String email = request.getParameter("email");
    String password = request.getParameter("password");

    try {
        PreparedStatement ps = con.prepareStatement(
            "SELECT * FROM admin_detail WHERE email = ? AND password = ?"
        );
        ps.setString(1, email);
        ps.setString(2, password);

        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            // Successful login
            session.setAttribute("admin_id", rs.getInt("admin_id"));
            session.setAttribute("admin_name", rs.getString("full_name"));
            session.setAttribute("admin_email", rs.getString("email"));

            response.sendRedirect("admin_dashboard.jsp");
        } else {
            // Login failed
%>
            <script>
                alert("Invalid email or password.");
                window.location.href = "admin_login.html";
            </script>
<%
        }
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>
