<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<title>Campus Complaints</title>

<style>
body { font-family: Arial; background:#f4f6fb; margin:0; }

.toggle-btn {
    padding:10px; margin:10px;
    border:none; cursor:pointer;
    color:white; border-radius:5px;
}
.latest { background:#007bff; }
.process { background:#ffc107; color:black; }
.resolved { background:#28a745; }

.section { display:none; margin:20px; }

table {
    width:100%;
    border-collapse:collapse;
    background:white;
}

th, td {
    border:1px solid #ddd;
    padding:8px;
    text-align:center;
}

th {
    background:#343a40;
    color:white;
}

.btn-action {
    padding:5px 8px;
    border:none;
    color:white;
    cursor:pointer;
    border-radius:4px;
}

.btn-process { background:orange; }
.btn-resolve { background:green; }

.status-pending { color:red; font-weight:bold; }
.status-process { color:orange; font-weight:bold; }
.status-resolved { color:green; font-weight:bold; }
</style>

<script>
function toggleSection(id){
    let sec = document.getElementById(id);
    sec.style.display = (sec.style.display === "block") ? "none" : "block";
}
</script>

</head>
<body>

<!-- HEADER -->
<jsp:include page="header.jsp" />

<h2 style="text-align:center;">Campus Complaints Dashboard</h2>

<button class="toggle-btn latest" onclick="toggleSection('latest')">Latest</button>
<button class="toggle-btn process" onclick="toggleSection('process')">In Process</button>
<button class="toggle-btn resolved" onclick="toggleSection('resolved')">Resolved</button>

<%
Connection conn = null;
PreparedStatement ps1=null, ps2=null, ps3=null;
ResultSet rs1=null, rs2=null, rs3=null;

try{
Class.forName("com.mysql.cj.jdbc.Driver");
conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/grievance_portal","root","lock");

ps1 = conn.prepareStatement("SELECT * FROM campus_complaints WHERE status='Pending'");
rs1 = ps1.executeQuery();

ps2 = conn.prepareStatement("SELECT * FROM campus_complaints WHERE status='In Process'");
rs2 = ps2.executeQuery();

ps3 = conn.prepareStatement("SELECT * FROM campus_complaints WHERE status='Resolved'");
rs3 = ps3.executeQuery();
%>

<!-- 🔵 LATEST -->
<div id="latest" class="section">
<h3>Latest Complaints</h3>

<table>
<tr>
<th>ID</th>
<th>Category</th>
<th>Other Category</th>
<th>Location</th>
<th>Class</th>
<th>Room</th>
<th>Priority</th>
<th>Description</th>
<th>Document</th>
<th>Secret Key</th>
<th>Status</th>
<th>Date</th>
<th>Action</th>
</tr>

<% while(rs1.next()){ %>
<tr>

<td><%= rs1.getInt("id") %></td>
<td><%= rs1.getString("category") %></td>
<td><%= rs1.getString("other_category") %></td>
<td><%= rs1.getString("location") %></td>
<td><%= rs1.getString("student_class") %></td>

<td>
<%
String room = rs1.getString("room_number");
out.print((room==null || room.trim().equals("")) ? "N/A" : room);
%>
</td>

<td><%= rs1.getString("priority") %></td>
<td><%= rs1.getString("description") %></td>

<td>
<%
String doc = rs1.getString("document_path");
if(doc!=null && !doc.trim().equals("")){
%>
<a href="uploads/<%= doc %>" target="_blank">View</a>
<% } else { %>No File<% } %>
</td>

<!-- MASKED SECRET KEY -->
<td>
<%
String key = rs1.getString("secret_key");
if(key!=null && key.length()>=4){
%>
****<%= key.substring(key.length()-4) %>
<% } else { %>N/A<% } %>
</td>

<td class="status-pending">Pending</td>
<td><%= rs1.getTimestamp("submitted_at") %></td>

<td>
<form action="UpdateCampusStatusServlet1" method="post">
<input type="hidden" name="id" value="<%= rs1.getInt("id") %>">
<input type="hidden" name="status" value="In Process">
<button class="btn-action btn-process"
onclick="return confirm('Move to In Process?')">In Process</button>
</form>
</td>

</tr>
<% } %>
</table>
</div>

<!-- 🟡 IN PROCESS -->
<div id="process" class="section">
<h3>In Process Complaints</h3>

<table>
<tr>
<th>ID</th>
<th>Category</th>
<th>Location</th>
<th>Description</th>
<th>Document</th>
<th>Secret Key</th>
<th>Status</th>
<th>Date</th>
<th>Action</th>
</tr>

<% while(rs2.next()){ %>
<tr>

<td><%= rs2.getInt("id") %></td>
<td><%= rs2.getString("category") %></td>
<td><%= rs2.getString("location") %></td>
<td><%= rs2.getString("description") %></td>

<td>
<%
String doc2 = rs2.getString("document_path");
if(doc2!=null && !doc2.trim().equals("")){
%>
<a href="uploads/<%= doc2 %>" target="_blank">View</a>
<% } else { %>No File<% } %>
</td>

<td>
<%
String key2 = rs2.getString("secret_key");
if(key2!=null && key2.length()>=4){
%>
****<%= key2.substring(key2.length()-4) %>
<% } else { %>N/A<% } %>
</td>

<td class="status-process">In Process</td>
<td><%= rs2.getTimestamp("submitted_at") %></td>

<td>
<form action="UpdateCampusStatusServlet" method="post">
<input type="hidden" name="id" value="<%= rs2.getInt("id") %>">
<input type="hidden" name="status" value="Resolved">
<button class="btn-action btn-resolve"
onclick="return confirm('Mark as Resolved?')">Resolve</button>
</form>
</td>

</tr>
<% } %>
</table>
</div>

<!-- 🟢 RESOLVED -->
<div id="resolved" class="section">
<h3>Resolved Complaints</h3>

<table>
<tr>
<th>ID</th>
<th>Category</th>
<th>Location</th>
<th>Description</th>
<th>Document</th>
<th>Secret Key</th>
<th>Status</th>
<th>Date</th>
</tr>

<% while(rs3.next()){ %>
<tr>

<td><%= rs3.getInt("id") %></td>
<td><%= rs3.getString("category") %></td>
<td><%= rs3.getString("location") %></td>
<td><%= rs3.getString("description") %></td>

<td>
<%
String doc3 = rs3.getString("document_path");
if(doc3!=null && !doc3.trim().equals("")){
%>
<a href="uploads/<%= doc3 %>" target="_blank">View</a>
<% } else { %>No File<% } %>
</td>

<td>
<%
String key3 = rs3.getString("secret_key");
if(key3!=null && key3.length()>=4){
%>
****<%= key3.substring(key3.length()-4) %>
<% } else { %>N/A<% } %>
</td>

<td class="status-resolved">Resolved</td>
<td><%= rs3.getTimestamp("submitted_at") %></td>

</tr>
<% } %>
</table>
</div>

<%
}catch(Exception e){
e.printStackTrace();
}
%>

</body>
</html>