<!-- adds new trainer from admin dashboard -->
<%@ page import="java.sql.*" %>
<%@ include file="db.jsp" %>
<%
    String name = request.getParameter("name");
    String email = request.getParameter("email");
    String phone = request.getParameter("phone");
    String specialty = request.getParameter("specialty");
    String shift = request.getParameter("shift");
    String experience = request.getParameter("experience");
    String password = request.getParameter("password");

    try {
        PreparedStatement ps = con.prepareStatement("INSERT INTO trainer_detail (full_name, email, password, phone, specialIty, shift, experience) VALUES (?, ?, ?, ?, ?, ?, ?)");
        ps.setString(1, name);
        ps.setString(2, email);
        ps.setString(3, password);
        ps.setString(4, phone);
        ps.setString(5, specialty);
        ps.setString(6, shift);
        ps.setInt(7, Integer.parseInt(experience));

        int i = ps.executeUpdate();
        if (i > 0) {
%>
            <script>
                alert("Trainer added successfully.");
                window.location.href = "admin_manage_trainers.jsp";
            </script>
<%
        } else {
%>
            <script>
                alert("Failed to add trainer.");
                history.back();
            </script>
<%
        }
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>
