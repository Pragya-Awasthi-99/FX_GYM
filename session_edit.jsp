<!-- edits the existing sessions -->
<%@ page import="java.sql.*" %>
<%@ include file="db.jsp" %>

<%
    String idParam = request.getParameter("id");
    int sessionId = 0;
    String clientName = "";
    String sessionTime = "";

    if (idParam != null) {
        sessionId = Integer.parseInt(idParam);

        // Update if POST
        if ("POST".equalsIgnoreCase(request.getMethod())) {
            clientName = request.getParameter("client_name");
            sessionTime = request.getParameter("session_time");

            PreparedStatement psUpdate = con.prepareStatement(
                "UPDATE sessions SET client_name = ?, session_time = ? WHERE session_id = ?");
            psUpdate.setString(1, clientName);
            psUpdate.setString(2, sessionTime);
            psUpdate.setInt(3, sessionId);
            psUpdate.executeUpdate();

            response.sendRedirect("trainer_schedule.jsp");
            return;
        }

        // Fetch current data
        PreparedStatement psSelect = con.prepareStatement("SELECT * FROM sessions WHERE session_id = ?");
        psSelect.setInt(1, sessionId);
        ResultSet rs = psSelect.executeQuery();
        if (rs.next()) {
            clientName = rs.getString("client_name");
            sessionTime = rs.getString("session_time").replace(" ", "T"); // for datetime-local input
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Session</title>
    <!-- <link rel="stylesheet" href="css/trainer_schedule.css"> -->
    <style>
        body {
    margin: 0;
    padding: 0;
    font-family: 'Segoe UI', sans-serif;
    background-image: url('images/bg3.png');
    background-size: cover;
    background-position: center;
    background-repeat: no-repeat;
    background-attachment: fixed;
}
        .edit-container {
            max-width: 500px;
    margin: 50px auto;
    background: rgba(255, 255, 255, 0.95);
    padding: 40px 30px;
    border-radius: 15px;
    box-shadow: 0 8px 24px rgba(0, 0, 0, 0.2);
        }
        input, button {
            display: block;
            width: 100%;
            padding: 10px;
            margin-top: 12px;
            border-radius: 6px;
            border: 1px solid #ccc;
        }
        button {
            background-color: #007bff;
            color: white;
            cursor: pointer;
            border: none;
        }
        button:hover {
            background-color: #0056b3;
        }
        .back-btn {
  display: inline-block;
  margin-top: 20px;
  margin-right: 20px;
  background-color: #007bff;
  color: white;
  padding: 10px 16px;
  text-decoration: none;
  border-radius: 6px;
  font-weight: bold;
  transition: background 0.3s;
}

.back-btn:hover {
  background-color: #0056b3;
}
    </style>
</head>
<body>
    <div style="text-align:right">
  <a href="trainer_schedule.jsp" class="back-btn"> Go Back</a>
</div>
<div class="edit-container">
    <h2>Edit Session</h2>
    <form method="post">
        <input type="text" name="client_name" placeholder="Enter client's name" value="<%= clientName %>" required>
        <input type="datetime-local" name="session_time" value="<%= sessionTime %>" required>
        <button type="submit">Update Session</button>
    </form>
</div>
</body>
</html>
