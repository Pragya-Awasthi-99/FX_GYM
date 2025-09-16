<!-- deletes trainer from admin dashboard -->
 <%@ page import="java.sql.*" %>
<%@ include file="db.jsp" %>
<%
    String idParam = request.getParameter("id");
    if (idParam != null) {
        try {
            int trainerId = Integer.parseInt(idParam);
            PreparedStatement ps = con.prepareStatement("DELETE FROM trainer_detail WHERE trainer_id = ?");
            ps.setInt(1, trainerId);
            int result = ps.executeUpdate();
            if (result > 0) {
%>
                <script>
                    alert("Trainer deleted successfully.");
                    window.location.href = "admin_manage_trainers.jsp";
                </script>
<%
            } else {
%>
                <script>
                    alert("Trainer not found or already deleted.");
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
            alert("No trainer ID provided.");
            history.back();
        </script>
<%
    }
%>
