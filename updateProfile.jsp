<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="db.jsp" %>

<%
    String email = (String) session.getAttribute("email");
    String goal = request.getParameter("goal");
    String experience = request.getParameter("experience");
    String shift = request.getParameter("shift");
    String trainerIdStr = request.getParameter("trainer_id");

    int trainer_id = 0;
    if (trainerIdStr != null && !trainerIdStr.isEmpty()) {
        trainer_id = Integer.parseInt(trainerIdStr);
    }
    String trainerName = "";
    

    try{
    if (trainer_id > 0 && con !=null) {
        PreparedStatement psName = con.prepareStatement("SELECT full_name FROM trainer_detail WHERE trainer_id=?");
        psName.setInt(1, trainer_id);
        ResultSet rsName = psName.executeQuery();
        if (rsName.next()) {
            trainerName = rsName.getString("full_name");
        }
        rsName.close();
        psName.close();
    }
}
catch(Exception e){
    out.println("Error fetching trainer: " + e.getMessage());
    }

boolean updateSuccess = false;
    try {
        PreparedStatement ps = con.prepareStatement(
            "UPDATE user_detail SET goal = ?, trainer = ?, trainer_id = ?, experience = ?, shift = ? WHERE email = ?");
        ps.setString(1, goal);
        ps.setString(2, trainerName);
        ps.setInt(3, trainer_id);
        ps.setString(4, experience);
        ps.setString(5, shift);
        ps.setString(6, email);

        int updated = ps.executeUpdate();

        if (updated > 0) {
            session.setAttribute("goal", goal);
            session.setAttribute("trainer", trainerName);
            session.setAttribute("experience",experience);
            session.setAttribute("shift", shift);
            updateSuccess = true;
        }
        ps.close();
        con.close();
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>
<% if (updateSuccess) { %>
<script>
    alert("Profile updated successfully!");
    window.location.href = "user.jsp";
</script>
<% } %>
<!-- logic working for the update profile form -->