<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Faculty &amp; Academic Complaint</title>

<style>
body{
font-family:Arial;
background:#f4f6fb;
margin:0;
}

.container{
width:800px;
margin:40px auto;
background:white;
padding:30px;
border-radius:10px;
box-shadow:0 5px 15px rgba(0,0,0,0.1);
}

h2{
text-align:center;
margin-bottom:10px;
}

.notice{
background:#eef4ff;
border-left:4px solid #4A90E2;
padding:12px 15px;
margin-bottom:20px;
font-size:14px;
border-radius:6px;
}

.key-note{
background:#fff7e6;
border-left:4px solid #f0ad4e;
padding:10px 14px;
margin-bottom:20px;
font-size:14px;
border-radius:6px;
}

.grid{
display:grid;
grid-template-columns:1fr 1fr;
gap:20px;
}

.full{
grid-column:1/3;
}

label{
font-weight:bold;
}

input,select,textarea{
width:100%;
padding:10px;
margin-top:5px;
border-radius:6px;
border:1px solid #ccc;
}

textarea{
resize:none;
}

button{
padding:10px 15px;
background:#4A90E2;
color:white;
border:none;
border-radius:6px;
cursor:pointer;
}

button:hover{
background:#357bd8;
}

.submit-btn{
width:100%;
margin-top:20px;
font-size:16px;
}
</style>

<script>
function toggleIdentity(){
let type=document.getElementById("identityType").value;
let fields=document.getElementById("identityFields");

if(type==="identified"){
fields.style.display="grid";
document.getElementById("studentName").required=true;
document.getElementById("rollNo").required=true;
document.getElementById("studentClass").required=true;
}else{
fields.style.display="none";
document.getElementById("studentName").required=false;
document.getElementById("rollNo").required=false;
document.getElementById("studentClass").required=false;
}
}

function generateKey(){
let chars="ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
let key="";
for(let i=0;i<8;i++){
key+=chars.charAt(Math.floor(Math.random()*chars.length));
}
document.getElementById("secretKey").value=key;
}
</script>

</head>

<body>

<jsp:include page="header.jsp"/>

<div class="container">

<h2>Faculty &amp; Academic Complaint</h2>

<div class="notice">
Your privacy is protected. Providing your identity is optional.
</div>

<div class="key-note">
Generate and save your Secret Key to track complaint.
</div>

<!-- ✅ Fixed form action -->
<form action="FacultyComplaintServlet" 
      method="post" 
      enctype="multipart/form-data">

<div class="grid">

<div class="full">
<label>Submit Complaint As</label>
<select name="identityType" id="identityType" onchange="toggleIdentity()" required>
<option value="anonymous">Anonymous</option>
<option value="identified">Identified</option>
</select>
</div>

<div id="identityFields" class="grid full" style="display:none;">
<div>
<label>Your Name</label>
<input type="text" id="studentName" name="studentName">
</div>

<div>
<label>Roll No</label>
<input type="text" id="rollNo" name="rollNo">
</div>

<div>
<label>Class</label>
<input type="text" id="studentClass" name="studentClass">
</div>
</div>

<div>
<label>Category</label>
<select name="category" required>
<option value="">Select</option>
<option>Faculty Behaviour</option>
<option>Unfair Grading</option>
<option>Attendance Issue</option>
<option>Teaching Quality</option>
<option>Internal Marks Issue</option>
<option>Syllabus Coverage</option>
<option>Other</option>
</select>
</div>

<div>
<label>Course</label>
<select name="course" required>
    <option value="">Select Course</option>
    <optgroup label="BCA">
        <option value="BCA1">BCA1</option>
        <option value="BCA2">BCA2</option>
        <option value="BCA3">BCA3</option>
    </optgroup>
    <optgroup label="BBA">
        <option value="BBA1">BBA1</option>
        <option value="BBA2">BBA2</option>
        <option value="BBA3">BBA3</option>
    </optgroup>
    <optgroup label="MCA">
        <option value="MCA1">MCA1</option>
        <option value="MCA2">MCA2</option>
        <option value="MCA3">MCA3</option>
    </optgroup>
    <optgroup label="MBA">
        <option value="MBA1">MBA1</option>
        <option value="MBA2">MBA2</option>
        <option value="MBA3">MBA3</option>
    </optgroup>
</select>
</div>

<div>
<label>Faculty Name</label>
<input type="text" name="facultyName" required>
</div>

<div>
<label>Secret Key</label>
<div style="display:flex;gap:10px;">
<input type="text" id="secretKey" name="secretKey" required>
<button type="button" onclick="generateKey()">Generate</button>
</div>
</div>

<div class="full">
<label>Description</label>
<textarea name="description" rows="5" required></textarea>
</div>

<div class="full">
<label>Upload Evidence</label>
<input type="file" name="evidence">
</div>

</div>

<button class="submit-btn">Submit Complaint</button>

</form>

</div>

</body>
</html>