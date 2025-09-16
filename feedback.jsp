<!-- page to view the queries at admin dashboard -->
<%@ page import="java.sql.*" %>
<%@ include file="db.jsp" %>
<!DOCTYPE html>
<html>
<head>
    <title>User Feedback</title>
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', sans-serif;
            background: url('images/bg1blurred.jpg') no-repeat center center fixed;
            background-size: cover;
            color: #fff;
        }

        h1 {
            text-align: center;
            font-family: 'Cormorant Garamond', serif;
            font-size: 2rem;
            margin: 30px 0 10px;
            color: #fefefe;
            text-shadow: 1px 1px 2px #000;
        }

        table {
            width: 90%;
            margin: auto;
            color:#000;
            border-collapse: collapse;
            background-color: #fff;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }

        th, td {
            padding: 12px 16px;
            border-bottom: 1px solid #ccc;
            text-align: left;
        }

        th {
            background-color: #007bff;
            color: white;
        }

        tr:hover {
            background-color: #f1f1f1;
        }

        .timestamp {
            font-size: 0.9em;
            color: #666;
        }
        a.back-btn {
        display: inline-block;
    background-color: #122335;
    color: white;
    padding: 10px 20px;
    text-decoration: none;
    margin: 30px 50px 0 0; /* top right bottom left */
    border-radius: 5px;
    font-weight: bold;
    transition: background-color 0.3s ease;
        }
        a.back-btn:hover{
            background-color: #313131;
        }
    </style>
</head>
<body>

<h1>User Feedback / Queries</h1>

<table>
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Email</th>
        <th>Message</th>
        <th>Sent At</th>
    </tr>

<%
    try {
        PreparedStatement ps = con.prepareStatement("SELECT * FROM user_query ORDER BY sent_at DESC");
        ResultSet rs = ps.executeQuery();

        while (rs.next()) {
%>
    <tr>
        <td><%= rs.getInt("message_id") %></td>
        <td><%= rs.getString("name") %></td>
        <td><%= rs.getString("email") %></td>
        <td><%= rs.getString("message") %></td>
        <td class="timestamp"><%= rs.getTimestamp("sent_at") %></td>
    </tr>
<%
        }
    } catch (Exception e) {
%>
    <tr><td colspan="5" style="color: red; text-align: center;"><%= e.getMessage() %></td></tr>
<%
    }
%>

</table>
<div style="text-align: right;">
    <a href="admin_dashboard.jsp" class="back-btn"> Back to Dashboard</a>
</div>
</body>
</html>
