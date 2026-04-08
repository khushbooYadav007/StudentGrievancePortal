<%@ page import="java.sql.*" %>
<%@ page import="model.DBConnection" %>

<%

String identityType = request.getParameter("identityType");
String studentName = request.getParameter("studentName");
String rollNo = request.getParameter("rollNo");
String studentClass = request.getParameter("studentClass");

String category = request.getParameter("category");
String course = request.getParameter("course");
String facultyName = request.getParameter("facultyName");
String description = request.getParameter("description");

String secretKey = request.getParameter("secretKey");

String complaintId = "GVMITM-" + System.currentTimeMillis();

Connection con = null;
PreparedStatement ps = null;

try {

    con = DBConnection.getConnection();

    String sql = "INSERT INTO grievances_facultyAcademics "
            + "(complaint_id, identity_type, student_name, roll_no, class, category, course, faculty_name, description, secret_key, status) "
            + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

    ps = con.prepareStatement(sql);

    ps.setString(1, complaintId);
    ps.setString(2, identityType);
    ps.setString(3, studentName);
    ps.setString(4, rollNo);
    ps.setString(5, studentClass);
    ps.setString(6, category);
    ps.setString(7, course);
    ps.setString(8, facultyName);
    ps.setString(9, description);
    ps.setString(10, secretKey);
    ps.setString(11, "Pending");

    ps.executeUpdate();
%>

<h2>Complaint Submitted Successfully</h2>

<p><b>Complaint ID:</b> <%=complaintId%></p>
<p><b>Secret Key:</b> <%=secretKey%></p>

<%
} catch(Exception e) {
    out.println("Error: " + e.getMessage());
}
%>