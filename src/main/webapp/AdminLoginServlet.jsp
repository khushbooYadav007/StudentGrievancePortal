<%@ page import="java.sql.*" %>
<%@ page import="model.DBConnection" %>

<%
String user = request.getParameter("username");
String pass = request.getParameter("password");

Connection conn = null;
PreparedStatement pstmt = null;
ResultSet rs = null;

try {
    conn = DBConnection.getConnection();

    String sql = "SELECT * FROM admin WHERE username = ? AND password = ?";
    pstmt = conn.prepareStatement(sql);
    pstmt.setString(1, user);
    pstmt.setString(2, pass);

    rs = pstmt.executeQuery();

    if (rs.next()) {

        // ✅ FIXED SESSION NAME
        session.setAttribute("admin", user);

        response.sendRedirect("adminDashboard.jsp");

    } else {

        request.setAttribute("error", "Username or Password Incorrect!");
        request.getRequestDispatcher("admin.jsp").forward(request, response);
    }

} catch (Exception e) {

    request.setAttribute("error", "Database Error: " + e.getMessage());
    request.getRequestDispatcher("admin.jsp").forward(request, response);

} finally {
    if(rs != null) rs.close();
    if(pstmt != null) pstmt.close();
    if(conn != null) conn.close();
}
%>