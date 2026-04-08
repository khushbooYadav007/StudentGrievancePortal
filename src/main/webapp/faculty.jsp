<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>GVMITM | Student Grievance Form</title>

    <style>
        :root {
            --primary: #4A90E2;
            --secondary: #50C878;
            --dark: #2c3e50;
            --light-bg: #f8fafc;
            --error: #e74c3c;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: var(--light-bg);
            margin: 0;
            padding: 0;
            color: var(--dark);
        }

        .form-container {
            max-width: 700px;
            margin: 40px auto;
            background: #fff;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.08);
            border-top: 10px solid var(--primary);
        }

        .form-header h1 {
            font-size: 24px;
            margin-bottom: 10px;
        }

        .form-description {
            font-size: 14px;
            color: #666;
            line-height: 1.6;
            margin-bottom: 15px;
            padding-bottom: 15px;
            border-bottom: 1px solid #eee;
        }

        /* ===== Account Info Section ===== */
        .account-bar {
            padding-top: 12px;
            padding-bottom: 12px;
            border-bottom: 1px solid #eee;
            display: flex;
            justify-content: space-between;
            align-items: center;
            font-size: 14px;
            color: #555;
            margin-bottom: 15px;
        }

        .account-left {
            display: flex;
            flex-direction: column;
            gap: 6px;
        }

        .account-left a {
            color: var(--primary);
            text-decoration: none;
            margin-left: 6px;
            font-weight: 500;
        }

        .account-right {
            font-size: 18px;
            color: #777;
        }
        /* ================================= */

        .required-notice {
            color: var(--error);
            font-size: 12px;
            margin-bottom: 20px;
        }

        .input-group {
            margin-bottom: 20px;
        }

        .input-group label {
            display: block;
            font-weight: 600;
            margin-bottom: 8px;
            font-size: 15px;
        }

        .input-group label span {
            color: var(--error);
        }

        .input-group input[type="text"],
        .input-group select,
        .input-group textarea {
            width: 100%;
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 6px;
            font-size: 14px;
            box-sizing: border-box;
        }

        .checkbox-group {
            display: flex;
            align-items: flex-start;
            gap: 10px;
            background: #f1f5f9;
            padding: 15px;
            border-radius: 8px;
            font-size: 13px;
        }

        .btn-submit {
            background-color: var(--primary);
            color: white;
            padding: 12px 30px;
            border: none;
            border-radius: 6px;
            font-weight: 600;
            cursor: pointer;
            font-size: 16px;
        }
    </style>
</head>

<body>

<%@ include file="header.jsp" %>

<div class="form-container">

    <div class="form-header">
        <h1>GVMITM-Student Grievance Form</h1>
    </div>

    <div class="form-description">
        This form is to be used to submit a grievance Students have been unable to satisfactorily
        resolve with the faculty, staff, students or others involved. Please complete all fields
        so your grievance can be reviewed.
        <br><br>
        Grievances may be submitted anonymously; however, unless you include your contact
        information, we will be unable to investigate your grievance or respond back to you
        regarding the subject matter and/or next steps.
    </div>

    <!-- ✅ Account Info Section -->
    

    <p class="required-notice">* Indicates required question</p>

     <form action="submitGrievance.jsp" method="POST">

    <div class="input-group">
    <label>Student College Roll No <span>*</span></label>
    <input type="text"
           name="rollNo"
           placeholder="Enter Roll Number"
           required
           inputmode="numeric"
           pattern="[0-9]+"
           maxlength="10"
           oninput="this.value=this.value.replace(/[^0-9]/g,'')"
           title="Only numbers are allowed">
</div>

    <!-- Student Name -->
<div class="input-group">
    <label>Student Name <span>*</span></label>
    <input type="text"
           name="studentName"
           placeholder="Enter Student Name"
           required
           pattern="[A-Za-z ]+"
           oninput="this.value=this.value.replace(/[^A-Za-z ]/g,'')"
           title="Only alphabets and spaces allowed">
</div>

    <div class="input-group">
        <label>Contact Number <span>*</span></label>
        <input
            type="tel"
            name="contactNo"
            placeholder="10-digit mobile number"
            pattern="[0-9]{10}"
            maxlength="10"
            required
            oninput="this.value = this.value.replace(/[^0-9]/g, '')">
        <small id="phoneError" style="color:#e74c3c; display:none;">
            Please enter a valid 10-digit mobile number
        </small>
    </div>

    <!-- ✅ Complaint Date Field -->
    <div class="input-group">
    <label>Complaint Date <span>*</span></label>
    <input 
        type="date" 
        name="complaintDate" 
        id="complaintDate" 
        required>
</div>
    

    <div class="input-group">
        <label>Course <span>*</span></label>
        <select name="course" required>
            <option value="" disabled selected>Choose</option>
            <option>MCA</option>
            <option>MBA</option>
            <option>BCA</option>
            <option>BBA</option>
        </select>
    </div>

    <div class="input-group">
        <label>Semester <span>*</span></label>
        <select name="semester" required>
            <option value="" disabled selected>Choose</option>
            <option>First</option>
            <option>Second</option>
            <option>Third</option>
            <option>Fourth</option>
            <option>Fifth</option>
            <option>Sixth</option>
        </select>
    </div>

    <div class="input-group">
        <label>Grievance Category <span>*</span></label>
        <select name="category" required>
            <option value="" disabled selected>Choose</option>
            <option>Administrative</option>
            <option>Academic</option>
        </select>
    </div>

    <div class="input-group">
        <label>Grievance Details <span>*</span></label>
        <textarea name="details" rows="4" placeholder="Your answer" required></textarea>
    </div>

    <div class="checkbox-group">
        <input type="checkbox" required>
        <label>
            I hereby declare that the information provided above is correct.
            <span style="color:red">*</span>
        </label>
    </div>

    <div style="margin-top:25px;">
        <button class="btn-submit" type="submit">Submit</button>
    </div>

</form>
     
</div>

<footer style="text-align:center; padding:20px; font-size:12px; color:#888;">
    © 2026 GVM Institute of Technology And Management | Student Welfare
</footer>
   <script>
    const phoneInput = document.querySelector('input[name="contactNo"]');
    const phoneError = document.getElementById('phoneError');

    phoneInput.addEventListener('blur', () => {
        const phone = phoneInput.value;
        if (!/^[0-9]{10}$/.test(phone)) {
            phoneError.style.display = 'block';
        } else {
            phoneError.style.display = 'none';
        }
    });
</script>
<script>
    // ===== Restrict Future Dates =====
    const dateInput = document.getElementById("complaintDate");

    const today = new Date();
    const year = today.getFullYear();
    const month = String(today.getMonth() + 1).padStart(2, '0');
    const day = String(today.getDate()).padStart(2, '0');

    const maxDate = year + "-" + month + "-" + day;

    dateInput.setAttribute("max", maxDate);

    // Extra safety: prevent manual future entry
    dateInput.addEventListener("change", function () {
        if (this.value > maxDate) {
            alert("Future dates are not allowed.");
            this.value = maxDate;
        }
    });
</script>
</body>



</html>
