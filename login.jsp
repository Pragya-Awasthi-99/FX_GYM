<%@ page session="true" %>
<%@ include file="db.jsp" %>
<%
    String email = request.getParameter("email");
    String password = request.getParameter("password");

    try {
        PreparedStatement ps = con.prepareStatement(
            "SELECT * FROM user_detail WHERE email=? AND password=?");
        ps.setString(1, email);
        ps.setString(2, password);
        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            // ✅ Store user details in session
            session.setAttribute("user_id", rs.getInt("user_id"));
            session.setAttribute("name", rs.getString("full_name"));
            session.setAttribute("email", rs.getString("email")); // <-- you’ll use this in viewProfile.jsp
            session.setAttribute("dob", rs.getString("dob"));
            session.setAttribute("phone", rs.getString("phone"));
            session.setAttribute("gender", rs.getString("gender"));
            session.setAttribute("goal", rs.getString("goal"));
            session.setAttribute("trainer", rs.getString("trainer"));
            session.setAttribute("experience", rs.getString("experience"));
            session.setAttribute("shift", rs.getString("shift"));

            response.sendRedirect("user.jsp"); // redirect to dashboard
        } else {
%>
<script>
    alert("Invalid email or password.");
    window.location.href = "index.html";
</script>
<%
        }
    } catch (Exception e) {
        out.println("<p>Login Error: " + e.getMessage() + "</p>");
    }
%>
