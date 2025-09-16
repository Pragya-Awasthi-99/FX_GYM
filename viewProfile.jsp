<%@ page import="java.sql.*" %>
<%@ page session="true" %>
<%@ include file="db.jsp" %>
<%
    String email = (String) session.getAttribute("email");
    String name = "", phone = "", dob = "", gender = "", goal = "", trainer = "", experience = "", shift = "";

    PreparedStatement ps = con.prepareStatement("SELECT * FROM user_detail WHERE email = ?");
    ps.setString(1, email);
    ResultSet rs = ps.executeQuery();
    if (rs.next()) {
        name = rs.getString("full_name");
        phone = rs.getString("phone");
        dob = rs.getString("dob");
        gender = rs.getString("gender");
        goal = rs.getString("goal");
        trainer = rs.getString("trainer");  // This should now work
        experience = rs.getString("experience");
        shift = rs.getString("shift");
    }
    rs.close();
    ps.close();
%>
<!DOCTYPE html>
<html>
<head>
  <title>View Profile</title>
  <!-- <link rel="stylesheet" href="user.css"> -->
  <style>
    body{
      background-image: url(images/bg3.png);
      background-size: cover;
      background-position: center;
      background-attachment: fixed;
      background-repeat: no-repeat;
    }
    .profile-page {
      max-width: 400px;
      margin: 60px auto;
      padding: 30px;
      background: #f9f9f9;
      border-radius: 15px;
      box-shadow: 0 4px 10px rgba(0, 0, 0, 0.3);
      font-family: "Segoe UI", sans-serif;
    }
    .profile-page h2 {
      text-align: center;
      margin-bottom: 30px;
       font-size: 24px;
        color: #333;
    }
    .profile-page p {
      font-size: 16px;
      margin: 8px 0;
      color: #444;
    }
    .profile-info .row {
  display: flex;
  justify-content: space-between;
  margin: 10px 0;
  padding: 8px 0;
  border-bottom: 1px solid #eee;
}
.label {
  font-weight: 600;
  color: #555;
  width: 120px;
}
.value {
  color: #333;
  flex: 1;
  text-align: left;
}
.back-btn {
  text-align: center;
  margin-top: 30px;
}
.back-btn a {
  display: inline-block;
  padding: 10px 20px;
  background-color: #2c3e50;
  color: #fff;
  text-decoration: none;
  border-radius: 8px;
  font-weight: 500;
  transition: background-color 0.3s ease;
}
.back-btn a:hover {
  background-color: #1a242f;
}

  </style>
</head>
<body>
  <div class="profile-page">
    <h2>Full Profile</h2>
    <div class="profile-info">
  <div class="row"><span class="label">Name:</span> <span class="value"><%= name %></span></div>
  <div class="row"><span class="label">Email:</span> <span class="value"><%= email %></span></div>
  <div class="row"><span class="label">Phone:</span> <span class="value"><%= phone %></span></div>
  <div class="row"><span class="label">DOB:</span> <span class="value"><%= dob %></span></div>
  <div class="row"><span class="label">Gender:</span> <span class="value"><%= gender %></span></div>
  <div class="row"><span class="label">Goal:</span> <span class="value"><%= goal %></span></div>
  <div class="row"><span class="label">Trainer:</span> <span class="value"><%= trainer %></span></div>
  <div class="row"><span class="label">Experience:</span> <span class="value"><%= experience %> years</span></div>
  <div class="row"><span class="label">Shift:</span> <span class="value"><%= shift %></span></div>
  </div>
  <div class="back-btn">
  <a href="user.jsp"> Go Back</a>
  </div>
  </div>
</body>
</html>



<!-- IT IS THE USER PROFILE PAGE, accessed from view profile button -->