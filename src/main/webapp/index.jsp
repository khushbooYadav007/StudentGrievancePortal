<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>StudentVoice | GVMITM Complaint Portal</title>
    <style>
        :root {
            --primary: #4A90E2;
            --secondary: #50C878;
            --dark: #2c3e50;
            --light-bg: #f8fafc;
        }

        /* Removed @property --angle as it is no longer needed */

        body {
            font-family: 'Segoe UI', Roboto, sans-serif;
            background-color: var(--light-bg);
            margin: 0;
            display: flex;
            flex-direction: column;
            align-items: center;
            color: var(--dark);
        }

        /* --- Hero --- */
        .hero {
            text-align: center;
            padding: 80px 20px 40px;
        }

        h1 { font-size: 3em; margin-bottom: 10px; color: #1a2a3a; }
        h1 span { color: var(--primary); }
        
        /* --- Cards --- */
        .container {
            display: flex;
            gap: 40px;
            margin-bottom: 80px;
            justify-content: center;
        }

        .card {
            background: white;
            padding: 40px;
            border-radius: 20px;
            width: 320px;
            text-align: center;
            position: relative;
            /* Added a subtle border since the glow is gone */
            border: 1px solid #e2e8f0; 
            transition: transform 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275), box-shadow 0.4s;
            cursor: pointer;
        }

        .card:hover {
            transform: scale(1.06) translateY(-10px);
            box-shadow: 0 20px 40px rgba(0,0,0,0.1);
            /* Border color change instead of rotating gradient */
            border-color: var(--primary);
        }

        /* Removed .card::before and .card::after (The rotating glow effect) */

        .btn {
            display: inline-block;
            margin-top: 25px;
            padding: 12px 30px;
            color: white;
            text-decoration: none;
            border-radius: 10px;
            font-weight: 600;
        }

        .faculty-btn { background-color: var(--primary); }
        .student-btn { background-color: var(--secondary); }

        /* --- Footer & Info --- */
        .info-section {
            background: white;
            width: 100%;
            padding: 80px 0;
            border-top: 1px solid #eee;
            text-align: center;
        }

        .steps-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 40px;
            max-width: 1100px;
            margin: 40px auto 0;
        }

        footer {
            background: #2c3e50;
            color: white;
            width: 100%;
            padding: 50px 0;
            text-align: center;
        }
    </style>
</head>
<body>

    <%@ include file="header.jsp" %>

    <div class="hero">
        <h1>Your Voice Matters.<br><span>GVMITM Campus Support.</span></h1>
        <p>Report concerns safely and help improve your college experience.</p>
    </div>

    <div class="container">
        <div class="card">
            <div style="font-size: 50px; margin-bottom: 15px;">👨‍🏫</div>
            <h3>Faculty &amp; Academic</h3>
            <p>Report issues regarding lectures, grading, or conduct.</p>
            <a href="FacultyAcademics.jsp" class="btn faculty-btn">File Report</a>
        </div>

        <div class="card">
            <div style="font-size: 50px; margin-bottom: 15px;">🏫</div>
            <h3>Campus &amp; Life</h3>
            <p>Hostel, Canteen, or Infrastructure grievances.</p>
            <a href="campus1.jsp" class="btn student-btn">File Report</a>
        </div>
         <div class="card">
        <div style="font-size: 50px; margin-bottom: 15px;">🚨</div>
        <h3>Bullying &amp; Harassment</h3>
        <p>Report bullying, harassment, or peer-to-peer misconduct safely.</p>
        <a href="Bullying.jsp" class="btn" style="background-color:#ff6b6b;">File Report</a>
    </div>
    </div>

    <div class="info-section">
        <h2>Process Overview</h2>
        <div class="steps-grid">
            <div class="step">
                <div style="font-size: 30px;">📝</div>
                <h4>1. Submit</h4>
                <p>Provide details securely and anonymously if preferred.</p>
            </div>
            <div class="step">
                <div style="font-size: 30px;">🔍</div>
                <h4>2. Review</h4>
                <p>Administration reviews the case within 48 working hours.</p>
            </div>
            <div class="step">
                <div style="font-size: 30px;">✅</div>
                <h4>3. Resolve</h4>
                <p>Stay updated on the progress through your track ID.</p>
            </div>
        </div>
    </div>

    <footer>
        <p>&copy; 2026 GVM Institute of Technology And Management | Student Welfare</p>
        <% java.util.Date date = new java.util.Date(); %>
        <small style="opacity: 0.6;">System Time: <%= date.toString() %></small>
    </footer>

</body>
</html>