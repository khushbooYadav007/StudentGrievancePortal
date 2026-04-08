<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Track Complaint</title>

<style>
body {
    font-family: Arial;
    background: #f4f6fb;
    text-align: center;
}

.container {
    margin-top: 80px;
}

input {
    padding: 10px;
    width: 250px;
    margin: 10px;
    border-radius: 5px;
    border: 1px solid #ccc;
}

button {
    padding: 10px 20px;
    background: #2563eb;
    color: white;
    border: none;
    border-radius: 5px;
    cursor: pointer;
}

.result {
    margin-top: 30px;
    background: white;
    padding: 20px;
    width: 50%;
    margin-left: auto;
    margin-right: auto;
    box-shadow: 0 0 10px #ccc;
}
</style>

</head>

<body>

<jsp:include page="header.jsp" />

<div class="container">
    <h2>Track Your Complaint</h2>

    <form action="TrackComplaintServlet1" method="post">
        <input type="text" name="complaint_id" placeholder="Enter Complaint ID" required><br>
        <input type="text" name="secret_key" placeholder="Enter Secret Key" required><br>
        <button type="submit">Track</button>
    </form>

<%
String status = (String) request.getAttribute("status");

if(status != null){
%>

<div class="result">
    <h3>Status: <%= status %></h3>
    <p><b>Category:</b> <%= request.getAttribute("category") %></p>
    <p><b>Description:</b> <%= request.getAttribute("description") %></p>
    <p><b>Date:</b> <%= request.getAttribute("date") %></p>
    <p><b>Type:</b> <%= request.getAttribute("type") %></p>
</div>

<% } %>

<%
String error = (String) request.getAttribute("error");
if(error != null){
%>
<p style="color:red;"><%= error %></p>
<% } %>

</div>

</body>
</html>