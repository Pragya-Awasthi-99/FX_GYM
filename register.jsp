<%@ include file="db.jsp" %>
<%
    String full_name = request.getParameter("name");
    String email = request.getParameter("email");
    String phone = request.getParameter("phone");
    String password = request.getParameter("password");
    String gender = request.getParameter("gender");
    String dob = request.getParameter("dob");

    try {
        PreparedStatement ps1 = con.prepareStatement(
            "INSERT INTO user_registration (full_name, email, phone, password, gender, dob) VALUES (?, ?, ?, ?, ?, ?)");
        ps1.setString(1, full_name);
        ps1.setString(2, email);
        ps1.setString(3, phone);
        ps1.setString(4, password);
        ps1.setString(5, gender);
        ps1.setString(6, dob);

        int result1 = ps1.executeUpdate();

        PreparedStatement ps2 = con.prepareStatement(
            "INSERT INTO user_detail (full_name, email, phone, password, gender, dob, goal, trainer, experience, shift) " +
            "VALUES (?, ?, ?, ?, ?, ?, '', '', '', '')");
        ps2.setString(1, full_name);
        ps2.setString(2, email);
        ps2.setString(3, phone);
        ps2.setString(4, password);
        ps2.setString(5, gender);
        ps2.setString(6, dob);

        int result2 = ps2.executeUpdate();

        if (result1 > 0 && result2 > 0) {
            session.setAttribute("name", full_name);
            session.setAttribute("email", email);
            session.setAttribute("dob", dob);
            session.setAttribute("phone", phone);

            session.setAttribute("goal", "");
            session.setAttribute("trainer", "");
            session.setAttribute("experience", "");
            session.setAttribute("shift", "");

            response.sendRedirect("user.jsp");
        } else {
            out.println(" Registration failed.");
        }
    } catch (Exception e) {
        out.println("Error: " + e);
    }
%>