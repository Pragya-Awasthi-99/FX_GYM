<%@ page contentType="application/json" %>
<%@ page import="org.json.*, java.sql.*, java.util.*" %>
<%@ page session="true" %>
<%@ include file="db.jsp" %>

<%
    String email = (String) session.getAttribute("email");
    if (email == null) {
        out.print("{\"error\": \"Not logged in\"}");
        return;
    }

    try {
        PreparedStatement ps = con.prepareStatement(
            "SELECT DAY(attendance_date) as day FROM attendance " +
            "WHERE email = ? AND status = TRUE " +
            "AND MONTH(attendance_date) = MONTH(CURDATE()) " +
            "AND YEAR(attendance_date) = YEAR(CURDATE())"
        );
        ps.setString(1, email);
        ResultSet rs = ps.executeQuery();

        List<Integer> presentDays = new ArrayList<>();
        while (rs.next()) {
            presentDays.add(rs.getInt("day"));
        }

        ps = con.prepareStatement(
            "SELECT COUNT(*) as attended FROM attendance " +
            "WHERE email = ? AND status = TRUE " +
            "AND MONTH(attendance_date) = MONTH(CURDATE()) " +
            "AND YEAR(attendance_date) = YEAR(CURDATE())"
        );
        ps.setString(1, email);
        rs = ps.executeQuery();

        int attended = 0;
        if (rs.next()) attended = rs.getInt("attended");

        int totalDays = Calendar.getInstance().getActualMaximum(Calendar.DAY_OF_MONTH);
        int missed = totalDays - attended;

        String lastLogin = "";
        ps = con.prepareStatement("SELECT last_login FROM user_detail WHERE email = ?");
        ps.setString(1, email);
        rs = ps.executeQuery();
        if (rs.next()) lastLogin = rs.getString("last_login");

        // Output JSON
        out.print("{");
        out.print("\"presentDays\": [");
        for (int i = 0; i < presentDays.size(); i++) {
            out.print("\"" + String.format("%d-%02d-%02d", Calendar.getInstance().get(Calendar.YEAR), Calendar.getInstance().get(Calendar.MONTH) + 1, presentDays.get(i)) + "\"");
            if (i != presentDays.size() - 1) out.print(",");
        }
        out.print("],");
        out.print("\"attendedCount\": " + attended + ",");
        out.print("\"missedCount\": " + missed + ",");
        out.print("\"totalDays\": " + totalDays + ",");
        out.print("\"lastLogin\": \"" + lastLogin + "\"");
        out.print("}");

    } catch (Exception e) {
        out.print("{\"error\": \"" + e.getMessage().replace("\"", "'") + "\"}");
    } finally {
        if (con != null) con.close();
    }
%>
