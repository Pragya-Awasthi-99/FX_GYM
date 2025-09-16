<!-- form page opened by clicking on add session at admin_manage_session.jsp -->
<%@ page import="java.sql.*" %>
<%@ include file="db.jsp" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    // Handle form submission
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String trainerId = request.getParameter("trainer_id");
        String clientName = request.getParameter("client_name");
        String sessionTime = request.getParameter("session_time");

        if (trainerId != null && clientName != null && sessionTime != null) {
            try {
                PreparedStatement ps = con.prepareStatement(
                    "INSERT INTO sessions (trainer_id, client_name, session_time) VALUES (?, ?, ?)"
                );
                ps.setInt(1, Integer.parseInt(trainerId));
                ps.setString(2, clientName);
                ps.setString(3, sessionTime.replace("T", " ")); // Convert to MySQL DATETIME

                int result = ps.executeUpdate();
                if (result > 0) {
%>
<script>
    alert("Session added successfully.");
    window.location.href = "admin_manage_session.jsp";
</script>
<%
                } else {
%>
<script>
    alert("Failed to add session.");
    history.back();
</script>
<%
                }
                ps.close();
            } catch (Exception e) {
%>
<script>
    alert("Error occurred: <%= e.getMessage() %>");
    history.back();
</script>
<%
            }
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Add New Session</title>
        <link rel="stylesheet" type="text/css" href="css/admin_manage.css">
<style>
        .form-container {
            width: 400px;
            margin: 50px auto;
            background: rgb(188, 181, 181);
            color: black;
            padding: 30px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        h2 {
            text-align: center;
            color: #1a1b1c;
        }
        input, select {
            width: 100%;
            padding: 10px;
            margin-top: 12px;
            margin-bottom: 20px;
            border: 1px solid #ccc;
            border-radius: 4px;
        }
        button {
            width: 100%;
            padding: 10px;
            background-color: #2874A6;
            color: white;
            border: none;
            border-radius: 5px;
            font-weight: bold;
        }
        button:hover {
            background-color: #1A5276;
        }
        .back-btn {
            display: inline-block;
            margin-top: 20px;
            text-decoration: none;
            color: #2874A6;
        }
    </style>
</head>
<body>

<div class="form-container">
    <h2>Add New Session</h2>
    <form method="post" action="add_session.jsp">
        <label for="trainer_id">Trainer:</label>
        <select name="trainer_id" required>
            <option value="">-- Select Trainer --</option>
            <%
                try {
                    PreparedStatement ps = con.prepareStatement("SELECT trainer_id, full_name FROM trainer_detail");
                    ResultSet rs = ps.executeQuery();
                    while (rs.next()) {
            %>
            <option value="<%= rs.getInt("trainer_id") %>"><%= rs.getString("full_name") %></option>
            <%
                    }
                    rs.close();
                    ps.close();
                } catch (Exception e) {
                    out.println("<option disabled>Error loading trainers</option>");
                }
            %>
        </select>

        <label for="client_name">Client Name:</label>
        <!-- <input type="text" name="client_name" required /> -->
        <select name="client_name" required>
            <option value="">-- Select Client --</option>
            <%
                try {
                    PreparedStatement ps = con.prepareStatement("SELECT full_name FROM user_detail");
                    ResultSet rs = ps.executeQuery();
                    while (rs.next()) {
                        String client = rs.getString("full_name");
            %>
            <option value="<%= client %>"><%= client %></option>
            <%
                    }
                    rs.close();
                    ps.close();
                } catch (Exception e) {
                    out.println("<option disabled>Error loading clients</option>");
                }
            %>
        </select>

        <label for="session_time">Session Time:</label>
        <input type="datetime-local" name="session_time" required />

        <button type="submit">Add Session</button>
    </form>
        <a href="admin_manage_session.jsp" class="back-btn">Go Back</a>
</div>

</body>
</html>
