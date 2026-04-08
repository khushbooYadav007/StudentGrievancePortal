<%@ page import="java.sql.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<title>Bullying Complaints</title>

<style>
body { font-family: Arial; background:#f4f6fb; margin:0; }

.toggle-btn {
    padding:12px; margin:15px; border:none; cursor:pointer;
    color:white; font-size:15px; border-radius:6px;
}

.latest { background:#007bff; }
.process { background:#ffc107; color:black; }
.resolved { background:#28a745; }

.section { display:none; margin:20px; }

table {
    width:100%; border-collapse:collapse;
    background:white; box-shadow:0 0 10px #ccc;
}

th,td {
    padding:10px; border:1px solid #ddd; text-align:center;
}

th { background:#343a40; color:white; }

.status-pending { color:red; font-weight:bold; }
.status-process { color:orange; font-weight:bold; }
.status-resolved { color:green; font-weight:bold; }

.btn-action {
    padding:6px 10px; border:none; color:white;
    cursor:pointer; border-radius:4px;
}

.btn-process { background:orange; }
.btn-resolve { background:green; }
</style>

<script>
function toggleSection(id){
    let sec = document.getElementById(id);
    sec.style.display = (sec.style.display==="block")?"none":"block";
}

function confirmAction(msg){
    return confirm(msg);
}
</script>

</head>

<body>

<jsp:include page="header.jsp" />

<h2 style="text-align:center;">Bullying Complaints Dashboard</h2>

<button class="toggle-btn latest" onclick="toggleSection('latest')">Latest</button>
<button class="toggle-btn process" onclick="toggleSection('process')">In Process</button>
<button class="toggle-btn resolved" onclick="toggleSection('resolved')">Resolved</button>

<%
Connection conn=null;
PreparedStatement ps1=null,ps2=null,ps3=null;
ResultSet rs1=null,rs2=null,rs3=null;

try{
Class.forName("com.mysql.cj.jdbc.Driver");
conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/grievance_portal","root","lock");

ps1=conn.prepareStatement("SELECT * FROM bullying_complaint WHERE status='Pending'");
rs1=ps1.executeQuery();

ps2=conn.prepareStatement("SELECT * FROM bullying_complaint WHERE status='In Process'");
rs2=ps2.executeQuery();

ps3=conn.prepareStatement("SELECT * FROM bullying_complaint WHERE status='Resolved'");
rs3=ps3.executeQuery();
%>

<!-- ================= PENDING ================= -->
<div id="latest" class="section">
<h3>Latest Complaints</h3>
<table>
<tr>
<th>ID</th><th>Identity</th><th>Name</th><th>Roll</th><th>Class</th>
<th>Category</th><th>Date</th><th>Location</th><th>Perpetrator</th>
<th>Description</th><th>Evidence</th><th>Status</th><th>Action</th>
</tr>

<% while(rs1.next()){ %>
<tr>
<td><%=rs1.getInt("id")%></td>
<td><%=rs1.getString("identity_type")%></td>
<td><%=rs1.getString("student_name")%></td>
<td><%=rs1.getString("roll_no")%></td>
<td><%=rs1.getString("student_class")%></td>
<td><%=rs1.getString("bullying_category")%></td>
<td><%=rs1.getDate("incident_date")%></td>
<td><%=rs1.getString("location")%></td>
<td><%=rs1.getString("perpetrator")%></td>
<td><%=rs1.getString("description")%></td>

<td>
<%
String f1=rs1.getString("evidence");
if(f1!=null && !f1.trim().equals("")){
%>
<a href="uploads/<%=f1%>" target="_blank">View</a>
<% } else { %>No File<% } %>
</td>

<td class="status-pending">Pending</td>

<td>
<form action="UpdateBullyingStatusServlet" method="post">
<input type="hidden" name="id" value="<%=rs1.getInt("id")%>">
<input type="hidden" name="status" value="In Process">
<button class="btn-action btn-process"
onclick="return confirmAction('Move to In Process?')">
Process
</button>
</form>
</td>

</tr>
<% } %>
</table>
</div>

<!-- ================= PROCESS ================= -->
<div id="process" class="section">
<h3>In Process</h3>
<table>
<tr>
<th>ID</th><th>Name</th><th>Category</th><th>Description</th><th>Status</th><th>Action</th>
</tr>

<% while(rs2.next()){ %>
<tr>
<td><%=rs2.getInt("id")%></td>
<td><%=rs2.getString("student_name")%></td>
<td><%=rs2.getString("bullying_category")%></td>
<td><%=rs2.getString("description")%></td>
<td class="status-process">In Process</td>

<td>
<form action="UpdateBullyingStatusServlet" method="post">
<input type="hidden" name="id" value="<%=rs2.getInt("id")%>">
<input type="hidden" name="status" value="Resolved">
<button class="btn-action btn-resolve"
onclick="return confirmAction('Mark as Resolved?')">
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
<h3>Resolved</h3>
<table>
<tr>
<th>ID</th><th>Name</th><th>Category</th><th>Description</th><th>Status</th>
</tr>

<% while(rs3.next()){ %>
<tr>
<td><%=rs3.getInt("id")%></td>
<td><%=rs3.getString("student_name")%></td>
<td><%=rs3.getString("bullying_category")%></td>
<td><%=rs3.getString("description")%></td>
<td class="status-resolved">Resolved</td>
</tr>
<% } %>
</table>
</div>

<%
}catch(Exception e){ e.printStackTrace(); }
%>

</body>
</html>