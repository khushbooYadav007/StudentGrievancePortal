<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>About - Student Grievance Portal</title>

<style>
body {
    font-family: Arial;
    background: #f4f6fb;
    margin: 0;
}

.container {
    width: 80%;
    margin: auto;
    margin-top: 40px;
    background: white;
    padding: 30px;
    box-shadow: 0 0 10px #ccc;
    border-radius: 10px;
}

h1 {
    color: #2563eb;
}

.section {
    margin-top: 25px;
}

ul {
    line-height: 1.8;
}

.highlight {
    color: #22c55e;
    font-weight: bold;
}
</style>

</head>

<body>

<jsp:include page="header.jsp" />

<div class="container">

    <h1>About Student Grievance Portal</h1>

    <div class="section">
        <p>
            The <span class="highlight">Student Grievance Portal</span> is a web-based application 
            developed to provide students with a secure and efficient platform to register 
            and track their complaints within the institution.
        </p>
    </div>

    <div class="section">
        <h2>🎯 Purpose</h2>
        <p>
            This system ensures that student concerns are properly recorded, monitored, 
            and resolved in a transparent manner. It reduces manual paperwork and 
            improves communication between students and administration.
        </p>
    </div>

    <div class="section">
        <h2>⚙️ Key Features</h2>
        <ul>
            <li>Submit complaints in multiple categories (Faculty, Campus, Bullying)</li>
            <li>Anonymous complaint submission</li>
            <li>Secure tracking using Complaint ID & Secret Key</li>
            <li>Status tracking with timeline</li>
            <li>Admin dashboard for complaint management</li>
            <li>File upload for evidence</li>
        </ul>
    </div>

    <div class="section">
        <h2>👥 Users</h2>
        <ul>
            <li><b>Students:</b> Submit and track complaints</li>
            <li><b>Admin:</b> View, manage, and resolve complaints</li>
        </ul>
    </div>

    <div class="section">
        <h2>🛠️ Technologies Used</h2>
        <ul>
            <li>Frontend: HTML, CSS, JSP</li>
            <li>Backend: Java Servlets</li>
            <li>Database: MySQL</li>
            <li>Server: Apache Tomcat</li>
        </ul>
    </div>

    <div class="section">
        <h2>🔒 Security</h2>
        <p>
            Each complaint is protected using a <span class="highlight">Secret Key</span>, 
            ensuring that only the concerned student can track their complaint.
        </p>
    </div>

</div>

</body>
</html>