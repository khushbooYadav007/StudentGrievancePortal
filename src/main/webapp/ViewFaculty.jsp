<%@ page import="java.sql.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<title>Faculty Complaints</title>

<style>
body {
    font-family: Arial;
    background: #f4f6fb;
    margin: 0;
}

/* Buttons */
.toggle-btn {
    padding: 12px;
    margin: 15px;
    border: none;
    cursor: pointer;
    color: white;
    font-size: 15px;
    border-radius: 6px;
}

.latest { background: #007bff; }
.process { background: #ffc107; color:black; }
.resolved { background: #28a745; }

.section {
    display: none;
    margin: 20px;
}

/* Table */
table {
    width: 100%;
    border-collapse: collapse;
    background: white;
    box-shadow: 0px 0px 10px #ccc;
}

th, td {
    padding: 10px;
    border: 1px solid #ddd;
    text-align: center;
}

th {
    background: #343a40;
    color: white;
}

/* Status Colors */
.status-pending { color: red; font-weight: bold; }
.status-process { color: orange; font-weight: bold; }
.status-resolved { color: green; font-weight: bold; }

/* Action buttons */
.btn-action {
    padding: 6px 10px;
    border: none;
    color: white;
    cursor: pointer;
    border-radius: 4px;
}

.btn-process { background: orange; }
.btn-resolve { background: green; }
</style>

<script>
// Toggle sections
function toggleSection(id) {
    let sec = document.getElementById(id);
    sec.style.display = (sec.style.display === "block") ? "none" : "block";
}

// Confirmation popup
function confirmAction(message) {
    return confirm(message);
}
</script>

</head>

<body>

<!-- ✅ HEADER -->
<jsp:include page="header.jsp" />

<h2 style="text-align:center;">Faculty Complaints Dashboard</h2>

<!-- ✅ BUTTONS -->
<button class="toggle-btn latest" onclick="toggleSection('latest')">Latest Complaints</button>
<button class="toggle-btn process" onclick="toggleSection('process')">In Process</button>
<button class="toggle-btn resolved" onclick="toggleSection('resolved')">Resolved Complaints</button>

<%
Connection conn = null;
PreparedStatement ps1 = null, ps2 = null, ps3 = null;
ResultSet rs1 = null, rs2 = null, rs3 = null;

try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/grievance_portal","root","lock");

    ps1 = conn.prepareStatement("SELECT * FROM grievances_facultyAcademics WHERE status='Pending'");
    rs1 = ps1.executeQuery();

    ps2 = conn.prepareStatement("SELECT * FROM grievances_facultyAcademics WHERE status='In Process'");
    rs2 = ps2.executeQuery();

    ps3 = conn.prepareStatement("SELECT * FROM grievances_facultyAcademics WHERE status='Resolved'");
    rs3 = ps3.executeQuery();
%>

<!-- ================= LATEST ================= -->
<div id="latest" class="section">
<h3>Latest Complaints</h3>

<table>
<tr>
<th>ID</th><th>Name</th><th>Roll</th><th>Class</th><th>Course</th>
<th>Faculty</th><th>Category</th><th>Description</th>
<th>Evidence</th><th>Status</th><th>Date</th><th>Action</th>
</tr>

<% while(rs1.next()) { %>
<tr>
<td><%= rs1.getString("complaint_id") %></td>
<td><%= rs1.getString("student_name") %></td>
<td><%= rs1.getString("roll_no") %></td>
<td><%= rs1.getString("class") %></td>
<td><%= rs1.getString("course") %></td>
<td><%= rs1.getString("faculty_name") %></td>
<td><%= rs1.getString("category") %></td>
<td><%= rs1.getString("description") %></td>

<td>
<%
String file1 = rs1.getString("evidence_path");
if(file1 != null && !file1.trim().equals("")) {
%>
<a href="uploads/<%= file1 %>" target="_blank">View</a>
<% } else { %>
No File
<% } %>
</td>

<td class="status-pending">Pending</td>
<td><%= rs1.getTimestamp("created_at") %></td>

<td>
<form action="UpdateFacultyStatusServlet" method="post">
<input type="hidden" name="id" value="<%= rs1.getString("complaint_id") %>">
<input type="hidden" name="status" value="In Process">

<button class="btn-action btn-process"
onclick="return confirmAction('Move this complaint to In Process?')">
In Process
</button>

</form>
</td>

</tr>
<% } %>
</table>
</div>

<!-- ================= IN PROCESS ================= -->
<div id="process" class="section">
<h3>In Process Complaints</h3>

<table>
<tr>
<th>ID</th><th>Name</th><th>Roll</th><th>Class</th><th>Course</th>
<th>Faculty</th><th>Category</th><th>Description</th>
<th>Evidence</th><th>Status</th><th>Date</th><th>Action</th>
</tr>

<% while(rs2.next()) { %>
<tr>
<td><%= rs2.getString("complaint_id") %></td>
<td><%= rs2.getString("student_name") %></td>
<td><%= rs2.getString("roll_no") %></td>
<td><%= rs2.getString("class") %></td>
<td><%= rs2.getString("course") %></td>
<td><%= rs2.getString("faculty_name") %></td>
<td><%= rs2.getString("category") %></td>
<td><%= rs2.getString("description") %></td>

<td>
<%
String file2 = rs2.getString("evidence_path");
if(file2 != null && !file2.trim().equals("")) {
%>
<a href="uploads/<%= file2 %>" target="_blank">View</a>
<% } else { %>
No File
<% } %>
</td>

<td class="status-process">In Process</td>
<td><%= rs2.getTimestamp("created_at") %></td>

<td>
<form action="UpdateFacultyStatusServlet" method="post">
<input type="hidden" name="id" value="<%= rs2.getString("complaint_id") %>">
<input type="hidden" name="status" value="Resolved">

<button class="btn-action btn-resolve"
onclick="return confirmAction('Mark this complaint as Resolved?')">
Resolve
</button>

</form>
</td>

</tr>
<% } %>
</table>
</div>

<!-- ================= RESOLVED ================= -->
<div id="resolved" class="section">
<h3>Resolved Complaints</h3>

<table>
<tr>
<th>ID</th><th>Name</th><th>Roll</th><th>Class</th><th>Course</th>
<th>Faculty</th><th>Category</th><th>Description</th>
<th>Evidence</th><th>Status</th><th>Date</th>
</tr>

<% while(rs3.next()) { %>
<tr>
<td><%= rs3.getString("complaint_id") %></td>
<td><%= rs3.getString("student_name") %></td>
<td><%= rs3.getString("roll_no") %></td>
<td><%= rs3.getString("class") %></td>
<td><%= rs3.getString("course") %></td>
<td><%= rs3.getString("faculty_name") %></td>
<td><%= rs3.getString("category") %></td>
<td><%= rs3.getString("description") %></td>

<td>
<%
String file3 = rs3.getString("evidence_path");
if(file3 != null && !file3.trim().equals("")) {
%>
<a href="uploads/<%= file3 %>" target="_blank">View</a>
<% } else { %>
No File
<% } %>
</td>

<td class="status-resolved">Resolved</td>
<td><%= rs3.getTimestamp("created_at") %></td>
</tr>
<% } %>
</table>
</div>

<%
} catch(Exception e) {
    e.printStackTrace();
}
%>

</body>
</html>