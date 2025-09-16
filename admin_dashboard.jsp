<%@ page import="java.sql.*" %>
<%@ include file="db.jsp" %>

<%
    if (session.getAttribute("admin_email") == null) {
        response.sendRedirect("admin_login.html");
    }
    String adminName = (String) session.getAttribute("admin_name");
%>
<%
    Statement stmt = con.createStatement();
    ResultSet rsUsers = stmt.executeQuery("SELECT COUNT(*) FROM user_registration");
    rsUsers.next();
    int totalUsers = rsUsers.getInt(1);

    ResultSet rsTrainers = stmt.executeQuery("SELECT COUNT(*) FROM trainer_detail");
    rsTrainers.next();
    int totalTrainers = rsTrainers.getInt(1);

    ResultSet rsAttendance = stmt.executeQuery("SELECT COUNT(*) FROM attendance WHERE attendance_date = CURDATE() AND status = true");
    rsAttendance.next();
    int attendanceToday = rsAttendance.getInt(1);
%>


<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">
    <link rel="stylesheet" type="text/css" href="css/trainer_dashboard.css">
    <style>
        .content-wrap{
            max-width: 500px;
        }
        h2{
            color: brown;
        }
        .time-stamp {
            margin-top: 15px;
            font-size: 1rem;
            color: #34495e;
            background: #f4f6f9;
            padding: 10px 15px;
            /* border-left: 5px solid #b03a2e; */
            border-radius: 5px;
            font-family: 'Segoe UI', sans-serif;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
        }

        .time-stamp strong {
            color: #b03a2e;
        }
    </style>
</head>
<body>

<!-- Navbar -->
<div class="navbar">
    <div class="navbar-left">
        <img src="images/logo.webp" alt="Gym Logo" class="logo">
    </div>
    <div class="navbar-right">
        <p>Hello <strong><%= adminName %></strong>, Welcome back!</p>
    </div>
</div>

<!-- Main Layout -->
<div class="container">
    <!-- Sidebar -->
    <aside class="sidebar">
        <h1>Admin Panel</h1>
        <ul>
            <li><a href="#dashboard-overview">Dashboard</a></li>
            <li><a href="#manage-users">Manage Users</a></li>
            <li><a href="#manage-trainers">Manage Trainers</a></li>
            <li><a href="#manage-sessions">Manage Sessions</a></li>
            <!-- <li><a href="#manage-packages">Manage Packages</a></li> -->
            <li><a href="#attendance-logs">Attendance Logs</a></li>
            <li><a href="#feedback">Feedback & Complaints</a></li>
            <li><a href="index.html" class="logout-btn">Log-out</a></li>
        </ul>
    </aside>

    <!-- Main Content -->
    <main class="main-content">
        <div class="content-wrap">

            <!-- Dashboard Overview -->
            <section id="dashboard-overview">
                <div class="section-card">
                    <h2>Dashboard Overview</h2>
                    <p>Summary of gym activity and usage.</p>
                <div class="stat-grid">
                    <div class="stat-card">
                        <h4><i class="fa fa-users" style="color: rgb(125, 111, 0);"></i> Users</h4>
                        <p><%= totalUsers %></p>
                    </div>
                    <div class="stat-card">
                        <h4><i class="fa fa-dumbbell" style="color: rgb(3, 3, 120);"></i> Trainers</h4>
                        <p><%= totalTrainers %></p>
                    </div>
                    <div class="stat-card">
                        <h4><i class="fa fa-calendar-check" style="color: green;"></i> Attendance Today</h4>
                        <p><%= attendanceToday %></p>
                    </div>
                </div>
                <p class="time-stamp">
                    <i class="fas fa-clock"></i> <strong>Currently:</strong>
                    <span id="currentTime">--</span>
                </p>
                </div>
            </section>

            <!-- Manage Users -->
            <section id="manage-users">
                <div class="section-card">
                    <h2>Manage Users</h2>
                    <p><strong>View, update, or remove gym members. Assign trainers and change packages.</strong></p>
                    <p>Lorem ipsum dolor sit amet consectetur adipisicing elit. Doloremque, similique.</p>
                    <p>Lorem ipsum dolor sit amet consectetur adipisicing.</p>
                    <a href="admin_manage_users.jsp" class="viewprofile-btn" style="background-color: green;">Open User Manager</a>
                </div>
            </section>

            <!-- Manage Trainers -->
            <section id="manage-trainers">
                <div class="section-card">
                    <h2>Manage Trainers</h2>
                    <p><strong>View trainer details, specialties, assigned clients, and more.</strong></p>
                    <p>Lorem ipsum dolor sit amet consectetur adipisicing elit. Doloremque, similique.</p>
                    <p>Lorem ipsum dolor sit amet consectetur adipisicing.</p>
                    <a href="admin_manage_trainers.jsp" class="viewprofile-btn" style="background-color: green;">Open Trainer Manager</a>
                </div>
            </section>

            <!-- Manage Sessions -->
            <section id="manage-sessions">
                <div class="section-card">
                    <h2>Manage Sessions</h2>
                    <p><strong>Track and update session schedules, time slots, and trainers.</strong></p>
                    <p>Lorem ipsum dolor sit amet consectetur adipisicing elit. Doloremque, similique.</p>
                    <p>Lorem ipsum dolor sit amet consectetur adipisicing.</p>
                    <a href="admin_manage_session.jsp" class="viewprofile-btn" style="background-color: green;">View Sessions</a>
                </div>
            </section>

            <!-- Manage Packages -->
            <!-- <section id="manage-packages">
                <div class="section-card">
                    <h2>Manage Packages</h2>
                    <p>Create or edit gym membership packages.</p>
                    <a href="packages.jsp" class="viewprofile-btn">Edit Packages</a>
                </div>
            </section> -->

            <!-- Attendance Logs -->
            <section id="attendance-logs">
                <div class="section-card">
                    <h2>Attendance Logs</h2>
                    <p><strong>View user check-in records, download reports, or modify entries.</strong></p>
                    <p>Lorem ipsum dolor sit amet consectetur adipisicing elit. Rem, perferendis.</p>
                    <p>Lorem, ipsum dolor sit amet consectetur adipisicing.</p>
                    <p>Lorem, ipsum dolor sit amet consectetur adipisicing elit. Saepe.</p>
                    <a href="view_attendance.jsp" class="viewprofile-btn" style="background-color: green;">Check Attendance</a>
                </div>
            </section>

            <!-- Feedback Section -->
            <section id="feedback">
                <div class="section-card">
                    <h2>Feedback & Complaints</h2>
                    <p><strong>View submitted complaints or reviews from users and take action.</strong></p>
                    <p>Lorem, ipsum dolor sit amet consectetur adipisicing elit.</p>
                    <p>Lorem ipsum dolor sit amet.</p>
                    <a href="feedback.jsp" class="viewprofile-btn" style="background-color: green;">Review Feedback</a>
                </div>
            </section>

        </div>
    </main>
</div>
<script>
  function updateClock() {
    const now = new Date();
    const options = { 
      weekday: 'short', year: 'numeric', month: 'short',
      day: 'numeric', hour: '2-digit', minute: '2-digit', second: '2-digit' 
    };
    document.getElementById('currentTime').textContent = now.toLocaleString('en-IN', options);
  }

  setInterval(updateClock, 1000);
  updateClock();
</script>

</body>
</html>
