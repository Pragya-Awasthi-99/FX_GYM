<%@ page session="true" %>
<%@ include file="db.jsp" %>
<%
    String email = request.getParameter("email");
    String password = request.getParameter("password");

    try {
        PreparedStatement ps = con.prepareStatement(
            "SELECT * FROM trainer_detail WHERE email=? AND password=?");
        ps.setString(1, email);
        ps.setString(2, password);
        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            session.setAttribute("trainer_id", rs.getInt("trainer_id"));
            session.setAttribute("name", rs.getString("full_name"));
            session.setAttribute("email", rs.getString("email"));
            session.setAttribute("phone", rs.getString("phone"));
            session.setAttribute("experience", rs.getInt("experience"));
            session.setAttribute("speciality", rs.getString("speciality"));
            session.setAttribute("shift", rs.getString("shift"));

            response.sendRedirect("trainer_dashboard.jsp"); 
        } else {
%>
<script>
    alert("Invalid email or password.");
    window.location.href = "trainer_login.html";
</script>
<%
        }
    } catch (Exception e) {
        out.println("<p>Login Error: " + e.getMessage() + "</p>");
    }
%>
<!-- CONNECTIVIVTY FOR TRAINER LOGIN -->