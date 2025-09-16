<!-- deletes the schedule of trainer -->
<%@ page import="java.sql.*" %>
<%@ include file="db.jsp" %>

<%
    String idParam = request.getParameter("id");
    if (idParam != null) {
        try {
            int sessionId = Integer.parseInt(idParam);
            PreparedStatement ps = con.prepareStatement("DELETE FROM sessions WHERE session_id = ?");
            ps.setInt(1, sessionId);
            ps.executeUpdate();
        } catch (Exception e) {
            out.println("Error: " + e.getMessage());
        }
    }
    response.sendRedirect("trainer_schedule.jsp");
%>
