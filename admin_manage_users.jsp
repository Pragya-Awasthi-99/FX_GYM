<!-- works at admin dashboard for managing the users -->
<%@ page import="java.sql.*" %>
<%@ include file="db.jsp" %>
<%
    if (session.getAttribute("admin_email") == null) {
        response.sendRedirect("admin_login.html");
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Manage Users</title>
    <link rel="stylesheet" type="text/css" href="css/admin_manage.css">
    <style>
        .back-btn {
    display: inline-block;
    background-color: #122335;
    color: white;
    padding: 10px 20px;
    text-decoration: none;
    border-radius: 5px;
    font-weight: bold;
    transition: background-color 0.3s ease;
}

.back-btn:hover {
    background-color: #1c3e66;
}
    </style>
</head>
<body>
<div style="text-align: right; padding: 15px;">
    <a href="admin_dashboard.jsp" class="back-btn"> Back to Dashboard</a>
</div>
<h2>Manage Users</h2>
<table>
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Email</th>
        <th>Phone</th>
        <th>Gender</th>
        <th>DOB</th>
        <th>Goal</th>
        <th>Trainer</th>
        <th>Experience</th>
        <th>Shift</th>
        <th>Actions</th>
    </tr>
    <%
        try {
            PreparedStatement ps = con.prepareStatement("SELECT * FROM user_detail");
            ResultSet rs = ps.executeQuery();
            while(rs.next()) {
    %>
    <tr>
        <td><%= rs.getInt("user_id") %></td>
        <td><%= rs.getString("full_name") %></td>
        <td><%= rs.getString("email") %></td>
        <td><%= rs.getString("phone") %></td>
        <td><%= rs.getString("gender") %></td>
        <td><%= rs.getString("dob") %></td>
        <td><%= rs.getString("goal") %></td>
        <td><%= rs.getString("trainer") %></td>
        <td><%= rs.getString("experience") %></td>
        <td><%= rs.getString("shift") %></td>
        <td>
            <a href="edit_user.jsp?id=<%= rs.getInt("trainer_id") %>" class="edit-btn">Edit</a>
            <a href="delete_user.jsp?id=<%= rs.getInt("trainer_id") %>" class="delete-btn" onclick="return confirm('Are you sure?')">Delete</a>
        </td>
    </tr>
    <% } } catch(Exception e) { out.println(e); } %>
</table>

<div class="add-user-form">
    <h3>Add New User</h3>
    <form action="add_user.jsp" method="post">
        <input type="text" name="name" placeholder="Full Name" required><br>
        <input type="email" name="email" placeholder="Email" required><br>
        <input type="text" name="phone" placeholder="Phone" required><br>
        <input type="text" name="gender" placeholder="Gender" required><br>
        <input type="date" name="dob" placeholder="DOB" required><br>
        <input type="text" name="goal" placeholder="Goal" required><br>
        <input type="text" name="trainer" placeholder="Trainer Name" required><br>
        <input type="text" name="experience" placeholder="Experience" required><br>
        <input type="text" name="shift" placeholder="Shift" required><br>
        <input type="password" name="password" placeholder="Password" required><br>
        <button type="submit" class="action-btn">Add User</button>
    </form>
</div>

</body>
</html>
