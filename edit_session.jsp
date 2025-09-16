<!-- edits sessions from admin_manage_session.jsp -->
<%@ page import="java.sql.*" %>
<%@ include file="db.jsp" %>

<%
    String sessionId = request.getParameter("session_id");
    String clientName = "";
    String sessionTime = "";

    if (sessionId != null) {
        try {
            PreparedStatement ps = con.prepareStatement("SELECT client_name, session_time FROM sessions WHERE session_id = ?");
            ps.setInt(1, Integer.parseInt(sessionId));
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                clientName = rs.getString("client_name");
                sessionTime = rs.getString("session_time").replace(" ", "T"); // for datetime-local input
            }
            rs.close();
            ps.close();
        } catch (Exception e) {
            out.println("Error fetching session: " + e.getMessage());
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Session</title>
    <link rel="stylesheet" type="text/css" href="css/admin_manage.css">
    <style>
        .container {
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
        input[type="text"], input[type="datetime-local"] {
            width: 100%;
            padding: 10px;
            margin-top: 12px;
            margin-bottom: 20px;
            border: 1px solid #ccc;
            border-radius: 4px;
        }
        button {
            padding: 10px 20px;
            background-color: #2874A6;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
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

<div class="container">
    <h2>Edit Session</h2>
    <form method="post" action="edit_session.jsp">
        <input type="hidden" name="session_id" value="<%= sessionId %>" />
        <label>Client Name:</label>
        <input type="text" name="client_name" value="<%= clientName %>" required />

        <label>Session Time:</label>
        <input type="datetime-local" name="session_time" value="<%= sessionTime %>" required />

        <button type="submit">Update Session</button>
    </form>
    <a href="admin_manage_session.jsp" class="back-btn">Go Back</a>
</div>

<%
    if (request.getMethod().equalsIgnoreCase("POST")) {
        String newClient = request.getParameter("client_name");
        String newTime = request.getParameter("session_time");

        try {
            PreparedStatement ps = con.prepareStatement("UPDATE sessions SET client_name = ?, session_time = ? WHERE session_id = ?");
            ps.setString(1, newClient);
            ps.setString(2, newTime.replace("T", " "));
            ps.setInt(3, Integer.parseInt(sessionId));
            int updated = ps.executeUpdate();
            ps.close();

            if (updated > 0) {
                response.sendRedirect("admin_manage_session.jsp");
            } else {
                out.println("<p>Failed to update session.</p>");
            }
        } catch (Exception e) {
            out.println("<p>Error updating session: " + e.getMessage() + "</p>");
        }
    }
%>

</body>
</html>
