<%@ page import="java.sql.*" %>
<%@ include file="db.jsp" %>

<%
    String sessionIdParam = request.getParameter("session_id");

    if (sessionIdParam != null) {
        try {
            int sessionId = Integer.parseInt(sessionIdParam);
            PreparedStatement ps = con.prepareStatement("DELETE FROM sessions WHERE session_id = ?");
            ps.setInt(1, sessionId);
            int result = ps.executeUpdate();

            if (result > 0) {
%>
                <script>
                    alert("Session deleted successfully.");
                    window.location.href = "admin_manage_session.jsp";
                </script>
<%
            } else {
%>
                <script>
                    alert("Session not found or already deleted.");
                    history.back();
                </script>
<%
            }
        } catch (Exception e) {
%>
            <script>
                alert("Error occurred: <%= e.getMessage() %>");
                history.back();
            </script>
<%
        }
    } else {
%>
        <script>
            alert("No session ID provided.");
            history.back();
        </script>
<%
    }
%>
