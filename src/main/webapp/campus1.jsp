<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Campus Facility Complaint</title>

<style>

body{
font-family:Arial;
background:#f4f6fb;
margin:0;
}

.container{
width:850px;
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

/* Show OTHER field */

function checkOther(){

let category=document.getElementById("category").value;
let otherField=document.getElementById("otherField");

if(category==="Other")
{
otherField.style.display="block";
}
else
{
otherField.style.display="none";
}

}

/* Secret Key Generator */

function generateKey(){

let chars="ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
let key="";

for(let i=0;i<8;i++)
{
key+=chars.charAt(Math.floor(Math.random()*chars.length));
}

document.getElementById("secretKey").value=key;

}

/* File validation */

function validateFile(input){

let file=input.files[0];

if(!file) return;

let allowed=["image/jpeg","image/png","application/pdf"];

if(!allowed.includes(file.type))
{
alert("Only PDF, JPG, PNG files are allowed.");
input.value="";
return;
}

if(file.size > 5*1024*1024)
{
alert("File size must be less than 5MB.");
input.value="";
}

}

</script>

</head>

<body>

<jsp:include page="header.jsp"/>

<div class="container">

<h2>Campus Facility Issue Report</h2>

<div class="notice">
You do not need to reveal your identity to report a campus issue. Your complaint helps improve campus facilities for everyone.
</div>

<div class="key-note">
Please generate and keep your Secret Key safe. You will need it later to check the status of your complaint.
</div>


<form action="CampusServlet" method="post" enctype="multipart/form-data">
<div class="grid">

<!-- CATEGORY -->

<div>

<label>Complaint Category</label>
<select name="category" id="category" onchange="checkOther()" required>

<option value="">Select Category</option>
<option>Hostel Issue</option>
<option>Canteen Issue</option>
<option>Cleanliness / Sanitation</option>
<option>Water Supply</option>
<option>Electricity Issue</option>
<option>Internet / WiFi Problem</option>
<option>Library Facility</option>
<option>Classroom Infrastructure</option>
<option>Security Issue</option>
<option>Transport / Bus Issue</option>
<option>Sports Facility</option>
<option>Parking Problem</option>
<option>Other</option>

</select>

</div>

<!-- LOCATION -->

<div>

<label>Location / Area</label>

<select name="location" required>

<option value="">Select Location</option>
<option>Hostel Block A</option>
<option>Hostel Block B</option>
<option>Academic Block</option>
<option>Library</option>
<option>Canteen</option>
<option>Main Gate</option>
<option>Parking Area</option>
<option>Sports Ground</option>
<option>Other</option>

</select>

</div>

<!-- CLASS -->

<div>

<label>Your Class (Optional)</label>
<input type="text" name="studentClass" placeholder="Example: B.Tech CSE 2nd Year">

</div>

<!-- ROOM NUMBER -->

<div>

<label>Room / Area Number (Optional)</label>
<input type="text" name="roomNumber" placeholder="Example: Room 203 / Lab 3">

</div>

<!-- PRIORITY -->

<div>

<label>Priority</label>

<select name="priority">

<option>Low</option>
<option>Medium</option>
<option>High</option>
<option>Emergency</option>

</select>

</div>

<!-- SECRET KEY -->

<div>

<label>Secret Key</label>

<div style="display:flex;gap:10px;">

<input type="text" id="secretKey" name="secretKey" required>

<button type="button" onclick="generateKey()">Generate</button>

</div>

</div>

<!-- OTHER FIELD -->

<div id="otherField" class="full" style="display:none;">

<label>Please Specify</label>
<input type="text" name="otherCategory">

</div>

<!-- DESCRIPTION -->

<div class="full">

<label>Complaint Description</label>

<textarea name="description" rows="5" required></textarea>

</div>

<!-- FILE UPLOAD -->

<div class="full">

<label>Upload Evidence (Optional)</label>

<input type="file" name="evidence"
accept=".pdf,.jpg,.jpeg,.png"
onchange="validateFile(this)">

</div>

</div>


<button type="submit" class="submit-btn">Submit Complaint</button>
</form>

</div>

</body>
</html>