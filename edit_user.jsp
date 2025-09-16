<%@ page import="java.sql.*" %>
<%@ include file="db.jsp" %>
<%
    int userId = Integer.parseInt(request.getParameter("id"));
    String msg = "";
    if (request.getParameter("update") != null) {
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
            PreparedStatement ps = con.prepareStatement(
                "UPDATE user_detail SET full_name=?, email=?, phone=?, password=?, gender=?, dob=?, goal=?, trainer=?, experience=?, shift=? WHERE user_id=?");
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
            ps.setInt(11, userId);

            int i = ps.executeUpdate();
            if (i > 0) {
                response.sendRedirect("admin_manage_users.jsp");
            } else {
                msg = "Update failed.";
            }
        } catch (Exception e) {
            msg = e.getMessage();
        }
    }

    PreparedStatement ps = con.prepareStatement("SELECT * FROM user_detail WHERE user_id=?");
    ps.setInt(1, userId);
    ResultSet rs = ps.executeQuery();
    rs.next();
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit User</title>
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', sans-serif;
            background: url('images/bg1blurred.jpg') no-repeat center center fixed;
            background-size: cover;
            color: #fff;
            }

        h2 {
            text-align: center;
            font-family: 'Cormorant Garamond', serif;
            font-size: 2rem;
            margin: 30px 0 10px;
            color: #fefefe;
            text-shadow: 1px 1px 2px #000;
            }

        form.edit {
            max-width: 500px;
            margin: 0 auto;
            background-color: #fff;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }

        label {
            display: block;
            font-weight: bold;
            margin-top: 15px;
            color: #333;
        }

        input[type="text"],
        input[type="email"],
        input[type="password"],
        input[type="date"] {
            width: 100%;
            padding: 10px;
            margin-top: 5px;
            border: 1px solid #ccc;
            border-radius: 6px;
            box-sizing: border-box;
            transition: border-color 0.3s;
        }

        input:focus {
            border-color: #007bff;
            outline: none;
        }

        .action-btn {
            margin-top: 25px;
            background-color: #007bff;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 16px;
            width: 100%;
            transition: background-color 0.3s;
        }

        .action-btn:hover {
            background-color: #0056b3;
        }

        p {
            margin-top: 15px;
            text-align: center;
            font-weight: bold;
        }
    </style>
</head>
<body>

<h2>Edit User</h2>

<form class="edit" method="post">
    <label for="name">Full Name:</label>
    <input type="text" id="name" name="name" value="<%= rs.getString("full_name") %>" required>

    <label for="email">Email:</label>
    <input type="email" id="email" name="email" value="<%= rs.getString("email") %>" required>

    <label for="phone">Phone:</label>
    <input type="text" id="phone" name="phone" value="<%= rs.getString("phone") %>" required>

    <label for="gender">Gender:</label>
    <input type="text" id="gender" name="gender" value="<%= rs.getString("gender") %>" required>

    <label for="dob">Date of Birth:</label>
    <input type="date" id="dob" name="dob" value="<%= rs.getString("dob") %>" required>

    <label for="goal">Goal:</label>
    <input type="text" id="goal" name="goal" value="<%= rs.getString("goal") %>" required>

    <label for="trainer">Trainer:</label>
    <input type="text" id="trainer" name="trainer" value="<%= rs.getString("trainer") %>" required>

    <label for="experience">Experience:</label>
    <input type="text" id="experience" name="experience" value="<%= rs.getString("experience") %>" required>

    <label for="shift">Shift:</label>
    <input type="text" id="shift" name="shift" value="<%= rs.getString("shift") %>" required>

    <label for="password">Password:</label>
    <input type="password" id="password" name="password" value="<%= rs.getString("password") %>" required>

    <button type="submit" name="update" class="action-btn">Update</button>
    <p style="color:rgb(244, 13, 13);"><%= msg %></p>
</form>

</body>
</html>
