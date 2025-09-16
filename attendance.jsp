<%@ page session="true" %>
<%@ include file="db.jsp" %>
<link rel="stylesheet" href="css/attendance.css">

<div class="attendance-section">
  <h2 class="attendance-heading">Mark Your Attendance</h2>

  <!-- Calendar Grid -->
  <div id="calendar" class="calendar" data-email="<%= session.getAttribute("email") %>"></div>

  <!-- Summary Section -->
  <div class="summary">
    <h3> Monthly Summary</h3>
    <p><strong>Last Check-in:</strong> <span id="lastLogin">--</span></p>
    <p><strong>Attendance This Month:</strong> <span id="attendedCount">--</span></p>
    <p><strong>Missed Days:</strong> <span id="missedCount">--</span></p>
    
    <p><strong>Progress:</strong></p>
    <div class="progress-bar">
      <div class="progress" id="progress" style="width: 0%;"></div>
    </div>
  </div>
</div>

<script src="attendance.js"></script>
