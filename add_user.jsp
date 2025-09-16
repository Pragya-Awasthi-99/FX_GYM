<%@ page import="java.sql.*" %>
<%@ include file="db.jsp" %>
<%
    String name = request.getParameter("name");
    String email = request.getParameter("email");
    String phone = request.getParameter("phone");
    String gender = request.getParameter("gender");
    String dob = request.getParameter("dob");
    String goal = request.getParameter("goal");
    String trainer = request.getParameter("trainer");
    String experience = request.getParameter("experience");
    String shift = request.getParameter("shift");
    String password = request.getParameter("password");

    try {
        PreparedStatement ps = con.prepareStatement("INSERT INTO user_detail (full_name, email, phone, password, gender, dob, goal, trainer, experience, shift) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)");
        ps.setString(1, name);
        ps.setString(2, email);
        ps.setString(3, phone);
        ps.setString(4, password);
        ps.setString(5, gender);
        ps.setString(6, dob);
        ps.setString(7, goal);
        ps.setString(8, trainer);
        ps.setString(9, experience);
        ps.setString(10, shift);

        int i = ps.executeUpdate();
        if (i > 0) {
%>
            <script>
                alert("User added successfully.");
                window.location.href = "admin_manage_users.jsp";
            </script>
<%
        } else {
%>
            <script>
                alert("Failed to add user.");
                history.back();
            </script>
<%
        }
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>
