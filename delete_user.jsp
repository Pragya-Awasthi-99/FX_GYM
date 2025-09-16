<!-- deletes user from admin page -->
 <%@ page import="java.sql.*" %>
<%@ include file="db.jsp" %>
<%
    String idParam = request.getParameter("id");
    if (idParam != null) {
        try {
            int userId = Integer.parseInt(idParam);
            PreparedStatement ps = con.prepareStatement("DELETE FROM user_detail WHERE user_id = ?");
            ps.setInt(1, userId);
            int result = ps.executeUpdate();
            if (result > 0) {
%>
                <script>
                    alert("User deleted successfully.");
                    window.location.href = "admin_manage_users.jsp";
                </script>
<%
            } else {
%>
                <script>
                    alert("User not found or already deleted.");
                    history.back();
                </script>
<%
            }
        } catch (Exception e) {
            out.println("Error: " + e.getMessage());
        }
    } else {
%>
        <script>
            alert("No user ID provided.");
            history.back();
        </script>
<%
    }
%>
