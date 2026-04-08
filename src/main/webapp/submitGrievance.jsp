<%@ page import="java.sql.*" %>
<%@ page import="java.time.*" %>
<%@ page import="model.DBConnection" %>

<%
String rollNo = request.getParameter("rollNo");
String studentName = request.getParameter("studentName");
String contactNo = request.getParameter("contactNo");
String complaintDate = request.getParameter("complaintDate");
String course = request.getParameter("course");
String semester = request.getParameter("semester");
String category = request.getParameter("category");
String details = request.getParameter("details");

/* ================= VALIDATION FIRST ================= */

// Roll number → only digits
if (rollNo == null || !rollNo.matches("\\d+")) {
    out.println("Invalid Roll Number");
    return;
}

// Student name → only letters & spaces
if (studentName == null || !studentName.matches("[A-Za-z ]+")) {
    out.println("Invalid Student Name");
    return;
}

// Contact number → exactly 10 digits
if (contactNo == null || !contactNo.matches("\\d{10}")) {
    out.println("Invalid Contact Number");
    return;
}

// Dropdowns
if (course == null || semester == null || category == null) {
    out.println("All dropdown fields are required");
    return;
}

// Date validation
LocalDate enteredDate = LocalDate.parse(complaintDate);
LocalDate todayDate = LocalDate.now();

if (enteredDate.isAfter(todayDate)) {
    out.println("Future dates are not allowed");
    return;
}

/* ================= DB INSERT AFTER VALIDATION ================= */

Connection con = null;
PreparedStatement ps = null;

try {
    con = DBConnection.getConnection();

    String sql = "INSERT INTO student_grievance " +
                 "(roll_no, student_name, contact_no, course, semester, category, details, created_at) " +
                 "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

    ps = con.prepareStatement(sql);
    ps.setString(1, rollNo);
    ps.setString(2, studentName);
    ps.setString(3, contactNo);
    ps.setString(4, course);
    ps.setString(5, semester);
    ps.setString(6, category);
    ps.setString(7, details);
    ps.setDate(8, java.sql.Date.valueOf(complaintDate));

    ps.executeUpdate();

    out.println("<h3 style='color:green;text-align:center;'>Grievance Submitted Successfully!</h3>");

} catch (Exception e) {
    out.println("<h3 style='color:red;text-align:center;'>Error: " + e.getMessage() + "</h3>");
} finally {
    if (ps != null) ps.close();
    if (con != null) con.close();
}
%>
