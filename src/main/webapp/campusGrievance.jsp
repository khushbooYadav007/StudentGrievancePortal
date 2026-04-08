<%@ page import="java.sql.*" %>
<%@ page import="java.time.*" %>
<%@ page import="model.DBConnection" %>

<%
/* ================= READ FORM PARAMETERS ================= */

String facultyName = request.getParameter("facultyName");
String department = request.getParameter("department");
String designation = request.getParameter("designation");
String incidentDate = request.getParameter("incidentDate");
String natureOfGrievance = request.getParameter("natureOfGrievance");
String targetPerson = request.getParameter("targetPerson");
String grievanceExplanation = request.getParameter("grievanceExplanation");
String declaration = request.getParameter("declaration");

/* ================= VALIDATION ================= */

// Faculty Name → letters & spaces only
if (facultyName == null || !facultyName.matches("[A-Za-z ]+")) {
    out.println("Invalid Faculty Name");
    return;
}

// Department
if (department == null || department.trim().isEmpty()) {
    out.println("Department is required");
    return;
}

// Designation
if (designation == null || designation.trim().isEmpty()) {
    out.println("Designation is required");
    return;
}

// Date validation
if (incidentDate == null) {
    out.println("Incident date is required");
    return;
}

LocalDate enteredDate = LocalDate.parse(incidentDate);
LocalDate todayDate = LocalDate.now();

if (enteredDate.isAfter(todayDate)) {
    out.println("Future dates are not allowed");
    return;
}

// Nature of grievance
if (natureOfGrievance == null) {
    out.println("Nature of grievance is required");
    return;
}

// Explanation
if (grievanceExplanation == null || grievanceExplanation.trim().length() < 10) {
    out.println("Grievance explanation must be at least 10 characters");
    return;
}

// Declaration
if (declaration == null) {
    out.println("Declaration must be accepted");
    return;
}

/* ================= DATABASE INSERT ================= */

Connection con = null;
PreparedStatement ps = null;

try {
    con = DBConnection.getConnection();

    String sql = "INSERT INTO campus_grievance " +
                 "(faculty_name, department, designation, incident_date, " +
                 "nature_of_grievance, target_person, grievance_explanation, declaration) " +
                 "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

    ps = con.prepareStatement(sql);

    ps.setString(1, facultyName);
    ps.setString(2, department);
    ps.setString(3, designation);
    ps.setDate(4, java.sql.Date.valueOf(incidentDate));
    ps.setString(5, natureOfGrievance);
    ps.setString(6, targetPerson);
    ps.setString(7, grievanceExplanation);
    ps.setString(8, declaration);

    ps.executeUpdate();

    out.println("<h3 style='color:green;text-align:center;'>Faculty Grievance Submitted Successfully!</h3>");

} catch (Exception e) {
    out.println("<h3 style='color:red;text-align:center;'>Error: " + e.getMessage() + "</h3>");
} finally {
    if (ps != null) ps.close();
    if (con != null) con.close();
}
%>
