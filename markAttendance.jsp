<%@ page import="java.sql.*" %>
<%@ include file="db.jsp" %>
<%
    String date = request.getParameter("date");
    String statusParam = request.getParameter("status"); // "true" or "false"
    String email = request.getParameter("email");

    boolean status = Boolean.parseBoolean(statusParam);

    try {
        PreparedStatement ps = con.prepareStatement(
            "INSERT INTO attendance (email, attendance_date, status) " +
            "VALUES (?, ?, ?) " +
            "ON DUPLICATE KEY UPDATE status = VALUES(status)"
        );
        ps.setString(1, email);
        ps.setString(2, date);
        ps.setBoolean(3, status);
        ps.executeUpdate();
        ps.close();
        
        response.setContentType("text/plain");
        out.print("success");
    } catch (Exception e) {
        e.printStackTrace();
        out.print("error: " + e.getMessage());
    } finally {
        if (con != null) con.close();
    }
%>
