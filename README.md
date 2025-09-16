FX GYM – Gym Management System

A JSP and Tomcat-based Gym Management System that allows admins and users to manage gym sessions, trainers, attendance, and user profiles.
Built using Java, JSP, Servlets, HTML, CSS, JavaScript, and MySQL, and deployed on Apache Tomcat.

---

 Features
- **Admin Login & Dashboard**
- **User Registration & Profile Management**
- **Trainer Management** (add, assign, view trainers)
- **Attendance Tracking** (calendar-based check-ins)
- **Reports & Progress Tracking**
- **Package / Membership Management**

---

 Tech Stack
- **Frontend:** JSP, HTML, CSS, JavaScript
- **Backend:** Java, Servlets
- **Database:** MySQL
- **Server:** Apache Tomcat 10

---

 Project Structure
```
FX_GYM1/
 ┣ css/               → Stylesheets
 ┣ images/            → Project images
 ┣ WEB-INF/           → JSP & config files
 ┣ add_user.jsp       → User registration
 ┣ admin_dashboard.jsp → Admin dashboard
 ┣ attendance.jsp     → Attendance management
 ┣ db.jsp             → Database connection file
 ┗ ...
```

---

 Setup & Installation
1. Clone this repo:
   ```bash
   git clone https://github.com/Pragya-Awasthi-99/FX_GYM.git
   ```
2. Import into **IntelliJ IDEA / Eclipse** as a **Java EE Project**.
3. Configure **Tomcat Server** in your IDE.
4. Create a MySQL database and import `db.sql` (if provided).
5. Update `db.jsp` with your MySQL credentials.
6. Run the project on **Tomcat** and open in browser:
   ```
   http://localhost:8080/FX_GYM1
   ```

---

 Author
- Developed by **Pragya Awasthi**

