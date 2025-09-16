<%@ page import="java.sql.*" %>
<%@ include file="db.jsp" %>

<%
    String fullName = request.getParameter("full_name");
    String email = request.getParameter("email");
    String phone = request.getParameter("phone");
    String password = request.getParameter("password");
    String experience = request.getParameter("experience");
    String speciality = request.getParameter("speciality");
    String shift = request.getParameter("shift");

    try {
        PreparedStatement ps = con.prepareStatement(
            "INSERT INTO trainer_detail (full_name, email, phone, password, experience, speciality, shift) VALUES (?, ?, ?, ?, ?, ?, ?)"
        );
        ps.setString(1, fullName);
        ps.setString(2, email);
        ps.setString(3, phone);
        ps.setString(4, password);
        ps.setInt(5, Integer.parseInt(experience));
        ps.setString(6, speciality);
        ps.setString(7, shift);

        int result = ps.executeUpdate();

        if (result > 0) {
%>
<script>
    alert("Trainer registered successfully!");
    window.location.href = "trainer_login.html";
</script>
<%
        } else {
%>
<script>
    alert("Registration failed. Try again.");
    window.history.back();
</script>
<%
        }

    } catch (Exception e) {
        out.println("<p>Error: " + e.getMessage() + "</p>");
    }
%>
<!-- THIS PAGE WORKS FOR THE CONNECTIVITY OF TRAINER at SIGN UP PAGE AND LAND TO THE TRAINER's DASHBOARD -->