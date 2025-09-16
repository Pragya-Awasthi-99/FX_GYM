<!-- Main page of trainer dashboard -->
<%@ page session="true" %>
    <%@ include file="db.jsp" %>
        <% String name=(String) session.getAttribute("name"); 
        String email=(String) session.getAttribute("email");
            String phone=(String) session.getAttribute("phone"); 
            String speciality=(String) session.getAttribute("speciality"); 
            String shift=String.valueOf(session.getAttribute("shift")); 
            String experience=String.valueOf(session.getAttribute("experience")); 
            if (name==null) {
            response.sendRedirect("index.html"); return; } %>

            <!DOCTYPE html>
            <html>

            <head>
                <title>Trainer Dashboard</title>
                <link rel="stylesheet" href="css/trainer_dashboard.css" />
            </head>

            <body>

                <header class="navbar">
                    <div class="navbar-left">
                        <img src="images/logo.webp" alt="Gym Logo" class="logo">
                    </div>
                    <div class="navbar-right">
                        <p>Hello Trainer <strong>
                                <%= name %>
                            </strong> , Welcome Back!</p>
                        <!-- <a href="trainer_profile.jsp" class="viewprofile-btn">View Profile</a> -->
                    </div>
                </header>

                <div class="container">
                    <!-- Sidebar -->
                    <aside class="sidebar">
                        <h1>Trainer Panel</h1>
                        <ul>
                            <li><a href="#trainer-profile">Dashboard</a></li>
                            <li><a href="#clients">My Clients</a></li>
                            <li><a href="#schedule">My Schedule</a></li>
                            <li><a href="index.html" class="logout-btn">Log-out</a></li>
                        </ul>
                    </aside>

                    <!-- Main Content -->
                    <main class="main-content">
                        <div class="content-wrap">

                            <!-- Trainer Profile Section -->
                            <section id="trainer-profile">
                                <div class="profile-card">
                                    <h2>Trainer Profile</h2>
                                    <img src="images/default-avatar.webp" alt="Profile Photo" />
                                    <table>
                                        <tr>
                                            <td>Name:</td>
                                            <td>
                                                <%= name %>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>Email:</td>
                                            <td>
                                                <%= email %>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>Phone:</td>
                                            <td>
                                                <%= phone %>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>Speciality:</td>
                                            <td>
                                                <%= speciality %>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>Experience:</td>
                                            <td>
                                                <%= experience %> years
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>Shift:</td>
                                            <td>
                                                <%= shift %>
                                            </td>
                                        </tr>
                                    </table>
                                </div>
                            </section>

                            <!-- Clients Section -->
                            <section id="clients">
                                <div class="section-card">
                                    <h2>Assigned Clients</h2>
                                    <p>View and manage clients assigned to you.</p>
                                    <p>Lorem ipsum dolor sit amet, consectetur adipisicing elit. Nihil veniam maxime
                                        illum in suscipit dolorem nisi sunt, architecto eaque expedita nostrum commodi
                                        totam id consequatur autem, asperiores sint aut odit atque necessitatibus.</p>
                                    <a href="trainer_clients.jsp" class="btn-view">View Clients</a>
                                </div>
                            </section>

                            <!-- Schedule Section -->
                            <section id="schedule">
                                <div class="section-card">
                                    <h2>My Schedule</h2>
                                    <p>Track upcoming sessions or assign new ones.</p>
                                    <p>Lorem ipsum dolor sit amet consectetur adipisicing elit. Facere dignissimos 
                                        quia fugiat esse ad autem harum quidem deserunt exercitationem 
                                        sunt, voluptatem atque omnis?</p>
                                    <a href="trainer_schedule.jsp" class="viewprofile-btn"
                                        style="text-decoration: none;">Manage Schedule</a>
                                </div>
                            </section>

                        </div>
                    </main>
                </div>

            </body>

            </html>
            <!-- Main page of trainer dashboard -->