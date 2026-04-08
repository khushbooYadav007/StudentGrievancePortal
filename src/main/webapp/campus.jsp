<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>GVMITM Faculty Grievance form</title>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@300;400;500;700&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Roboto', sans-serif;
            background-color: #f0ebf8;
            margin: 0;
            padding: 0;
            display: flex;
            flex-direction: column;
            align-items: center;
            padding-bottom: 50px;
        }

        .form-wrapper {
            width: 100%;
            max-width: 640px;
            margin-top: 12px;
        }

        .header-card {
            background-color: #fff;
            border-radius: 8px;
            border-top: 10px solid rgb(103, 58, 183);
            border-left: 1px solid #dadce0;
            border-right: 1px solid #dadce0;
            border-bottom: 1px solid #dadce0;
            padding: 24px;
            margin-bottom: 12px;
        }

        .header-card h1 {
            font-size: 32px;
            font-weight: 400;
            margin: 0 0 12px 0;
            color: #202124;
        }

        .header-card p {
            font-size: 14px;
            color: #202124;
            line-height: 1.5;
            margin-bottom: 10px;
        }

        /* Email Switch Section Styling */
        .account-section {
            border-top: 1px solid #dadce0;
            padding-top: 15px;
            margin-top: 15px;
            font-size: 14px;
            color: #5f6368;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .account-section a {
            color: #1a73e8;
            text-decoration: none;
            font-weight: 500;
        }

        .account-section a:hover {
            text-decoration: underline;
        }

        .not-shared-row {
            display: flex;
            align-items: center;
            gap: 8px;
            margin-top: 8px;
            color: #70757a;
            font-size: 13px;
        }

        .required-notice {
            color: #d93025;
            font-size: 14px;
            margin-top: 15px;
        }

        .question-card {
            background-color: #fff;
            border-radius: 8px;
            border: 1px solid #dadce0;
            padding: 24px;
            margin-bottom: 12px;
        }

        .question-label {
            font-size: 16px;
            font-weight: 500;
            color: #202124;
            margin-bottom: 12px;
            display: block;
        }

        .required-star {
            color: #d93025;
            margin-left: 2px;
        }

        .sub-label {
            font-size: 12px;
            color: #70757a;
            margin-bottom: 15px;
            display: block;
        }

        input[type="text"], input[type="date"], textarea, select {
            width: 100%;
            padding: 10px 0;
            border: none;
            border-bottom: 1px solid #dadce0;
            font-size: 14px;
            background-color: transparent;
            outline: none;
        }

        input:focus, textarea:focus, select:focus {
            border-bottom: 2px solid rgb(103, 58, 183);
        }

        .option-container {
            display: flex;
            align-items: center;
            margin-bottom: 12px;
            cursor: pointer;
        }

        .option-container input {
            margin-right: 12px;
            accent-color: rgb(103, 58, 183);
        }

        .button-row {
            display: flex;
            justify-content: space-between;
            padding: 10px 0;
        }

        .submit-btn {
            background-color: rgb(103, 58, 183);
            color: white;
            padding: 10px 24px;
            border: none;
            border-radius: 4px;
            font-weight: 500;
            cursor: pointer;
        }

        .clear-btn {
            background: none;
            border: none;
            color: rgb(103, 58, 183);
            font-weight: 500;
            cursor: pointer;
        }
    </style>
</head>
<body>

    <%@ include file="header.jsp" %>

    <div class="form-wrapper">
        <form action="campusGrievance.jsp" method="POST">
            
            <div class="header-card">
                <h1>GVMITM Faculty Grievance form</h1>
                <p>This form is to be used to submit a grievance Teaching Faculty have been unable to satisfactorily resolve with the Other faculty members , staff, students, or others involved. Please complete all fields so your grievance can be reviewed.</p>
                <p>Grievances may be submitted anonymously; however, unless you include your contact information, we will be unable to investigate your grievance or respond back to you regarding the subject matter and/or next steps.</p>
                
                

                <div class="required-notice">* Indicates required question</div>
            </div>

            <div class="question-card">
                <label class="question-label">Name of The Faculty</label>
                <input type="text" name="facultyName" placeholder="Your answer">
            </div>

            <div class="question-card">
                <label class="question-label">Department Name</label>
                <label class="option-container">
                    <input type="radio" name="department" value="Computer Applications">
                    <span class="option-text">Department of Computer Applications</span>
                </label>
                <label class="option-container">
                    <input type="radio" name="department" value="Management">
                    <span class="option-text">Department of Management</span>
                </label>
            </div>

            <div class="question-card">
                <label class="question-label">Designation</label>
                <input type="text" name="designation" placeholder="Your answer">
            </div>

            <div class="question-card">
                <label class="question-label">Date of Incident/ Situation <span class="required-star">*</span></label>
                <input type="date" name="incidentDate" required max="<%= new java.text.SimpleDateFormat("yyyy-MM-dd").format(new java.util.Date()) %>">
            </div>

            <div class="question-card">
                <label class="question-label">Nature of Grievance <span class="required-star">*</span></label>
                <select name="natureOfGrievance" required>
                    <option value="" disabled selected>Choose</option>
                    <option value="Administration of policies">Administration of policies</option>
                    <option value="Infringement of faculty rights">Infringement of faculty rights</option>
                    <option value="Promotion and/or tenure concerns">Promotion and/or tenure concerns</option>
                    <option value="Questions of policies and procedures">Questions of policies and procedures</option>
                    <option value="Salary">Salary</option>
                    <option value="Violations of academic freedom">Violations of academic freedom</option>
                    <option value="Working conditions">Working conditions</option>
                    <option value="Others">Others</option>
                </select>
            </div>

            <div class="question-card">
                <label class="question-label">If this is a grievance against a specific person(s), please list their names and titles</label>
                <textarea name="targetPerson" rows="2" placeholder="Your answer"></textarea>
            </div>

            <div class="question-card">
                <label class="question-label">PLEASE EXPLAIN YOUR grievance <span class="required-star">*</span></label>
                <span class="sub-label">(Provide a concise statement of the action or inaction giving rise to the grievance...)</span>
                <textarea name="grievanceExplanation" rows="4" required placeholder="Your answer"></textarea>
            </div>

            <div class="question-card">
                <label class="question-label">Declaration <span class="required-star">*</span></label>
                <label class="option-container">
                    <input type="checkbox" name="declaration" value="I Accept" required>
                    <span class="option-text">I Accept</span>
                </label>
            </div>

            <div class="button-row">
                <button type="submit" class="submit-btn">Submit</button>
                <button type="reset" class="clear-btn">Clear form</button>
            </div>
        </form>
    </div>
</body>
</html>