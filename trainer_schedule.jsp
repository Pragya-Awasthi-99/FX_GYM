<%@ page session="true" %>
<%@ include file="db.jsp" %>
<%
    if (session.getAttribute("trainer_id") == null || session.getAttribute("name") == null) {
        response.sendRedirect("trainer_login.jsp");
        return;
    }
    int trainerId = Integer.parseInt(session.getAttribute("trainer_id").toString());
    String trainerName = session.getAttribute("name").toString();

    // Handle new session POST
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String client = request.getParameter("client_name");
        String time = request.getParameter("session_time");

        PreparedStatement psInsert = con.prepareStatement(
            "INSERT INTO sessions (trainer_id, client_name, session_time) VALUES (?, ?, ?)");
        psInsert.setInt(1, trainerId);
        psInsert.setString(2, client);
        psInsert.setString(3, time);
        psInsert.executeUpdate();
    }

    // Fetch sessions
    PreparedStatement ps = con.prepareStatement(
        "SELECT * FROM sessions WHERE trainer_id=? ORDER BY session_time ASC");
    ps.setInt(1, trainerId);
    ResultSet rs = ps.executeQuery();
%>

<!DOCTYPE html>
<html>
<head>
  <title>Manage Schedule</title>
  <link rel="stylesheet" href="css/trainer_schedule.css">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

  <style>
    .session-list {
      list-style: none;
      padding: 0;
    }
    .session-item {
      background: #f0f0f0;
      padding: 14px 20px;
      margin: 10px 0;
      border-radius: 10px;
      display: flex;
      justify-content: space-between;
      align-items: center;
      box-shadow: 1px 2px 6px rgba(0,0,0,0.1);
    }
    .session-left {
      font-size: 15px;
    }
    .session-actions {
      display: flex;
      gap: 16px;
    }
    .edit-icon, .delete-icon {
      cursor: pointer;
      font-size: 18px;
      color: #333;
      transition: color 0.3s;
    }
    .edit-icon:hover {
      color: #007bff;
    }
    .delete-icon:hover {
      color: #dc3545;
    }
    .back-btn {
      margin: 10px;
      padding: 6px 14px;
      background: #007bff;
      color: white;
      border-radius: 6px;
      text-decoration: none;
    }
    .back-btn:hover {
      background: #0056b3;
    }
  </style>
</head>
<body>
    <div style="text-align:right">
  <a href="trainer_dashboard.jsp" class="back-btn"> Go Back</a>
</div>

  <div class="container">
    <!-- <main class="main-content"> -->
      <h2>Schedule for <%= trainerName %></h2>
<!-- Adding a new session -->
      <form method="post">
        <input type="text" name="client_name" placeholder="Client Name" required>
        <input type="datetime-local" name="session_time" required>
        <button type="submit">Add Session</button>
      </form>
<!-- Listing all the sessions -->
      <div class="card">
        <h3>Upcoming Sessions For The Week</h3>
        <ul class="session-list">
        <%
            while (rs.next()) {
              int sessionId = rs.getInt("session_id");
        %>
            <li class="session-item">
                <div class="session-left">
              <strong><%= rs.getString("client_name") %></strong>
              <%= rs.getTimestamp("session_time") %>
            </div>
            <div class="session-actions">
              <i class="fas fa-pencil-alt edit-icon" title="Edit" onclick="editSession('<%= sessionId %>')"></i>
              <i class="fas fa-times delete-icon" title="Delete" onclick="deleteSession('<%= sessionId %>')"></i>
            </div>
            </li>
        <%
            }
        %>
        </ul>
      </div>
    </main>
  </div>
  <script>
    function editSession(session_id) {
          console.log("EDIT session_id:", session_id);
      window.location.href = 'session_edit.jsp?id=' + session_id;
    }

    function deleteSession(session_id) {
      console.log("DELETE session_id:", session_id);
      if (confirm("Are you sure you want to delete this session?")) {
        window.location.href = 'session_delete.jsp?id=' + session_id;
      }
    }
  </script>
</body>
</html>
