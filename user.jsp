<%@ page session="true" %>
<%@ include file="db.jsp" %>
<%
    String name = (String) session.getAttribute("name");
    String email = (String) session.getAttribute("email");
    String dob = (String) session.getAttribute("dob");
    String phone = (String) session.getAttribute("phone");
    String goal = (String) session.getAttribute("goal");
    String trainer = (String) session.getAttribute("trainer");
    String experience = (String) session.getAttribute("experience");
    String shift = (String) session.getAttribute("shift");
    if (name == null) {
        response.sendRedirect("index.html");
        return;
    }
%>
<!DOCTYPE html>
<html>

<head>
    <title>User Profile</title>
    <link rel="stylesheet" href="css/user.css" />
</head>

<body>
    <header class="navbar">
        <div class="navbar-left">
            <img src="images/logo.webp" alt="FX Gym Logo" class="logo">
        </div>
        <div class="navbar-right">
            <p>Hey <strong>
                    <%= name %>
                </strong>, Welcome to FX Gym!</p>
                <a href="viewProfile.jsp" class="viewprofile-btn">View Profile</a>

        </div>
    </header>
    <div class="container">
        <aside class="sidebar">
            <h1>User-Dashboard</h1>
            <ul>
                <li><a href="#profile">Dashboard</a></li>
                <li><a href="#complete-profile">Complete Your Profile</a></li>
                <li><a href="#attendance">Attendance</a></li>
                <li><a href="#package">Package</a></li>
                <li><a href="#equipment">Equipment</a></li>
                <li><a href="index.html" class="logout-btn">Log-out</a></li>
            </ul>
        </aside>
<!-- Profile section -->
        <main class="main-content">
            <div class="content-wrap">
                <section id="profile">
                    <div class="profile-card">
                        <h2>Your Profile</h2>
                        <img src="images/default-avatar.webp" alt="Profile Photo" />
                        <table>
                            <tr>
                                <td>Full Name</td>
                                <td><%= name %></td>
                            </tr>
                            <tr>
                                <td>Email</td>
                                <td><%= email %></td>
                            </tr>
                            <tr>
                                <td>DOB</td>
                                <td><%= dob %></td>
                            </tr>
                            <tr>
                                <td>Mobile</td>
                                <td><%= phone %></td>
                            </tr>
                        </table>
                    </div>
                </section>
<!-- Update Profile -->
                <section id="complete-profile">
                    <form action="updateProfile.jsp" method="post">
                        <h2>Update Your Profile</h2>
                        <label>Goals:</label>
                        <input type="text" name="goal" placeholder="E.g. Weight Loss" required />

                        <label for="trainer">Trainer Name:</label>
                            <!-- <select name="trainer" id="trainer" required style="width: 100%; padding: 10px;">
                                <option value="">-- Select Trainer --</option>
                                <option value="John Doe">John Doe</option>
                                <option value="Arshifa">Arshifa</option>
                                <option value="Rahul Verma">Rahul Verma</option>
                                <option value="Mike Brown">Mike Brown</option>
                                <option value="Jane Smith">Jane Smith</option>
                            </select> -->
                            <select name="trainer_id" required>
                                <option value="">-- Select Trainer --</option>
                                <%
                                PreparedStatement ps = con.prepareStatement("SELECT trainer_id, full_name FROM trainer_detail");
                                ResultSet rs = ps.executeQuery();
                                while (rs.next()) {
                                    int tid = rs.getInt("trainer_id");
                                    String tname = rs.getString("full_name");
                                    String selected = (trainer != null && tname.equals(trainer)) ? "selected" : "";
                                %>
                                <option value="<%= tid %>" <%= selected %>><%= tname %></option>
                                <%
                                    }
                                rs.close();
                                ps.close();
                                %>
                            </select>
                        <label for="experience">Experience:</label>
                        <input type="text" name="experience" placeholder="Are you a fresher at any gym?" required />

                        <label for="shift">Shift:</label>
                        <input type="text" name="shift" required placeholder="e.g. 9am - 11am"/>

                        <button type="submit">Update Profile</button>
                    </form>
                </section>
<!-- Attendance section -->
                <section id="attendance">
                    <jsp:include page="attendance.jsp"/>
                </section>

                <section id="package">
                    <div class="card">
                        <h2>Your Package</h2>
                        <p><strong>Package Name:</strong> Platinum Membership</p>
                        <p><strong>Start Date:</strong> 1 June 2025</p>
                        <p><strong>End Date:</strong> 1 September 2025</p>
                        <p><strong>Cost:</strong> ₹4500</p>
                        <p><strong>Includes:</strong> Gym + Zumba + Diet Plan + Personal Trainer</p>
                    </div>
                </section>

                <section id="equipment">
                    <div class="card">
                        <h2>Recommended Equipment</h2>
                        <ul>
                            <li>Dumbbells – 10kg pair</li>
                            <li>Kettlebell – 8kg</li>
                            <li>Resistance Bands</li>
                            <li>Foam Roller</li>
                            <li>Yoga Mat</li>
                        </ul>
                        <p>Ask your trainer for customized equipment suggestions based on your goals.</p>
                    </div>
                </section>


            </div>
        </main>
    </div>
</body>
</html>

<!-- THIS IS THE MAIN PAGE OF USER DASHBOARD -->