<!-- works at admin dashboard for managing the trainers -->
<%@ page import="java.sql.*" %>
<%@ include file="db.jsp" %>
<%
    String message = "";
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String name = request.getParameter("full_name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String phone = request.getParameter("phone");
        String specialty = request.getParameter("specialIty");
        String shift = request.getParameter("shift");
        String experienceStr = request.getParameter("experience");

        try {
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO trainer_detail (full_name, email, password, phone, specialIty, shift, experience) VALUES (?, ?, ?, ?, ?, ?, ?)");
            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, password);
            ps.setString(4, phone);
            ps.setString(5, specialty);
            ps.setString(6, shift);
            ps.setInt(7, Integer.parseInt(experienceStr));

            int i = ps.executeUpdate();
            if (i > 0) {
                message = "Trainer added successfully!";
            } else {
                message = "Failed to add trainer.";
            }
        } catch (Exception e) {
            message = "Error: " + e.getMessage();
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Manage Trainers</title>
    <link rel="stylesheet" type="text/css" href="css/admin_manage.css">
</head>
<body>

<h2>Trainer Management</h2>

<!-- <a class="add-btn" href="trainer_signup.jsp">+ Add New Trainer</a> -->

<table class="user-table">
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Email</th>
        <th>Phone</th>
        <th>Specialty</th>
        <th>Shift</th>
        <th>Experience</th>
        <th>Actions</th>
    </tr>

<%
    try {
        PreparedStatement ps = con.prepareStatement("SELECT * FROM trainer_detail");
        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
%>
    <tr>
        <td><%= rs.getInt("trainer_id") %></td>
        <td><%= rs.getString("full_name") %></td>
        <td><%= rs.getString("email") %></td>
        <td><%= rs.getString("phone") %></td>
        <td><%= rs.getString("specialIty") %></td>
        <td><%= rs.getString("shift") %></td>
        <td><%= rs.getInt("experience") %></td>
        <td>
            <a href="edit_trainer.jsp?id=<%= rs.getInt("trainer_id") %>" class="edit-btn">Edit</a>
            <a href="delete_trainer.jsp?id=<%= rs.getInt("trainer_id") %>" class="delete-btn" onclick="return confirm('Are you sure?')">Delete</a>
        </td>
    </tr>
<%
        }
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>
</table>

<div class="add-trainer-form">
    <h3>Add New Trainer</h3>
    <form action="add_trainer.jsp" method="post" class="trainer-form">
    <input type="text" name="name" placeholder="Full Name" required>
    <input type="email" name="email" placeholder="Email" required>
    <input type="text" name="phone" placeholder="Phone" required>
    <input type="text" name="specialty" placeholder="Specialty" required>
    <input type="text" name="shift" placeholder="Shift" required>
    <input type="number" name="experience" placeholder="Experience (years)" required>
    <input type="password" name="password" placeholder="Password" required>
    <button type="submit">Add Trainer</button>
</form>

</div>

</body>
</html>
