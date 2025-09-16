<%@ page import="java.sql.*" %>
<%@ page session="true" %>
<%@ include file="db.jsp" %>
<%
    String trainerName = (String) session.getAttribute("name");

    if (trainerName == null) {
        response.sendRedirect("index.html");
        return;
    }

    PreparedStatement ps = con.prepareStatement(
        "SELECT full_name, email, goal, phone, registration_date FROM user_detail WHERE trainer = ?");
    ps.setString(1, trainerName);
    ResultSet rs = ps.executeQuery();
    int rowCount=0;
%>

<!DOCTYPE html>
<html>
<head>
  <title>My Clients</title>
  <link rel="stylesheet" href="css/trainer_clients.css" />
</head>
<body>
    <div style="text-align:right">
  <a href="trainer_dashboard.jsp" class="back-btn"> Go Back</a>
</div>
  <div class="client-container">
    <h2>Clients Assigned to <%= trainerName %></h2>
    <table class="client-table">
      <thead>
        <tr>
          <th>Name</th>
          <th>Email</th>
          <th>Goal</th>
          <th>Phone</th>
          <th>Joined At</th>
        </tr>
      </thead>
      <tbody>
        <%
          while (rs.next()) {
            rowCount++;
        %>
        <tr>
          <td><%= rs.getString("full_name") %></td>
          <td><%= rs.getString("email") %></td>
          <td><%= rs.getString("goal") %></td>
          <td><%= rs.getString("phone") %></td>
          <td><%= rs.getTimestamp("registration_date") %></td>
        </tr>
        <%
          }
        rs.close();
        ps.close();
        con.close();
        %>
      </tbody>
    </table>
            <p style="margin-top: 15px; font-weight: bold;">Total Clients: <%= rowCount %></p>
  </div>
</body>
</html>
