<%@ page import="java.sql.*, java.util.*" %>
<%@ include file="db.jsp" %>
<!DOCTYPE html>
<html>
<head>
    <title>View Client Attendance</title>
    <link rel="stylesheet" type="text/css" href="css/admin_manage.css">
    <style>
        .back-btn {
                display: block;
                width: fit-content;
                margin: 30px auto;
                padding: 10px 20px;
                background-color: #122335;
                color: white;
                text-decoration: none;
                border-radius: 5px;
                font-weight: bold;
                text-align: center;
            }
        .back-btn:hover{
            background-color: #123244;
        }
    </style>
</head>
<body>

    <h2>Client Attendance Records</h2>

<%
    try {
        String query = "SELECT u.full_name, a.attendance_date, a.status " +
                       "FROM attendance a " +
                       "JOIN user_detail u ON a.email = u.email " +
                       "ORDER BY a.attendance_date DESC, u.full_name ASC";
        PreparedStatement ps = con.prepareStatement(query);
        ResultSet rs = ps.executeQuery();
%>

    <table>
        <tr>
            <th>Client Name</th>
            <th>Date</th>
            <th>Status</th>
        </tr>
<%
        while (rs.next()) {
            String name = rs.getString("full_name");
            java.sql.Date date = rs.getDate("attendance_date");
            boolean status = rs.getBoolean("status");
%>
        <tr>
            <td><%= name %></td>
            <td><%= date %></td>
            <td><%= status ? "Present" : "Absent" %></td>
        </tr>
<%
        }
    } catch (Exception e) {
%>
        <p style="color: red; text-align: center;">Error loading attendance: <%= e.getMessage() %></p>
<%
    }
%>
    </table>

    <a class="back-btn" href="admin_dashboard.jsp">Back to Dashboard</a>

</body>
</html>
