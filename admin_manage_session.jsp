<!-- manages session at the admin dashboard -->
 <%@ page import="java.sql.*" %>
<%@ include file="db.jsp" %>
<!DOCTYPE html>
<html>
<head>
    <title>Manage Sessions - Admin</title>
    <link rel="stylesheet" type="text/css" href="css/admin_manage.css">
    <style>
        .button {
        padding: 8px 14px;
        background-color: #2874A6;
        color: white;
        text-decoration: none;
        border-radius: 5px;
        display: inline-block;
        margin: 5px 2px;
        font-size: 14px;
        transition: background-color 0.3s ease;
        white-space: nowrap;
    }

    .button:hover {
        background-color: #1A5276;
    }

    .delete-button {
        background-color: crimson;
    }

    .delete-button:hover {
        background-color: #b30000;
    }
    .back-btn {
        margin: 20px auto;
        display: block;
        width: fit-content;
        padding: 10px 20px;
        background-color: #122335;
        color: white;
        text-decoration: none;
        border-radius: 5px;
    }
    @media screen and (max-width: 768px) {
        table, th, td {
            font-size: 12px;
        }
    }

    </style>
</head>
<body>

<h2>Manage Training Sessions</h2>

<table>
    <tr>
        <th>Session ID</th>
        <th>Trainer Name</th>
        <th>Client Name</th>
        <th>Session Time</th>
        <th>Actions</th>
    </tr>

<%
    try {
        String query = "SELECT s.session_id, t.full_name AS trainer_name, s.client_name, s.session_time " +
                       "FROM sessions s " +
                       "JOIN trainer_detail t ON s.trainer_id = t.trainer_id";
        PreparedStatement ps = con.prepareStatement(query);
        ResultSet rs = ps.executeQuery();

        while(rs.next()) {
            int sessionId = rs.getInt("session_id");
            String trainerName = rs.getString("trainer_name");
            String clientName = rs.getString("client_name");
            Timestamp sessionTime = rs.getTimestamp("session_time");
%>
    <tr>
        <td><%= sessionId %></td>
        <td><%= trainerName %></td>
        <td><%= clientName %></td>
        <td><%= sessionTime %></td>
        <td>
            <a href="edit_session.jsp?session_id=<%= sessionId %>" class="button">Edit</a>
            <a href="delete_session.jsp?session_id=<%= sessionId %>" class="button" style="background-color: crimson;">Delete</a>
            <a href="add_session.jsp" class="button" style="background-color: green;">Add Session</a>
        </td>
    </tr>
<%
        }
        rs.close();
        ps.close();
    } catch(Exception e) {
        out.println("<tr><td colspan='5'>Error: " + e.getMessage() + "</td></tr>");
    }
%>
</table>

<a href="admin_dashboard.jsp" class="back-btn">Back to Dashboard</a>

</body>
</html>
