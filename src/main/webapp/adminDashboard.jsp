<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%
    if(session.getAttribute("admin") == null){
        response.sendRedirect("admin.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&display=swap" rel="stylesheet">
    
    <style>
        :root {
            --primary: #2563eb;
            --bg: #f8fafc;
            --card-bg: #ffffff;
        }

        body {
            font-family: 'Inter', sans-serif;
            background: var(--bg);
            margin: 0;
            display: flex;
            flex-direction: column;
            align-items: center;
        }

        .container {
            width: 90%;
            max-width: 1000px;
            margin-top: 50px;
            text-align: center;
        }

        /* Initial Big Button */
        .main-action-card {
    background: var(--primary);
    color: white;
    padding: 20px 40px; /* Reduced vertical padding from 40px to 20px */
    border-radius: 10px; /* Slightly tighter corners */
    cursor: pointer;
    box-shadow: 0 4px 6px -1px rgba(37, 99, 235, 0.2);
    transition: all 0.2s ease;
    display: inline-flex; /* Changed to flex for better alignment */
    flex-direction: column;
    align-items: center;
    min-width: 250px; /* Reduced from 300px */
    margin-bottom: 20px;
}

        .main-action-card:hover {
    transform: translateY(-2px); /* Subtle lift instead of scaling up */
    background: #1d4ed8;
    box-shadow: 0 10px 15px -3px rgba(37, 99, 235, 0.3);
}

        .main-action-card h2 { 
    margin: 0; 
    font-size: 1.2rem; /* Smaller font size */
}
      .main-action-card p {
    margin-top: 5px; 
    font-size: 0.85rem; /* Smaller sub-text */
    opacity: 0.8;
}
        /* Hidden Category Section */
        .category-section {
            display: none; /* Hidden by default */
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-top: 30px;
            animation: fadeIn 0.5s ease forwards;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .type-card {
            background: var(--card-bg);
            padding: 25px;
            border-radius: 12px;
            text-decoration: none;
            color: #334155;
            border: 1px solid #e2e8f0;
            box-shadow: 0 4px 6px -1px rgba(0,0,0,0.05);
            transition: all 0.3s ease;
        }

        .type-card:hover {
            border-color: var(--primary);
            color: var(--primary);
            transform: translateY(-5px);
        }

        .type-card.urgent:hover {
            border-color: #ef4444;
            color: #ef4444;
        }

        .logout-link {
            margin-top: 50px;
            display: block;
            color: #64748b;
            text-decoration: none;
            font-size: 0.9rem;
        }

        .logout-link:hover { color: #ef4444; }
    </style>
</head>
<body>

<jsp:include page="header.jsp" />

<div class="container">
    <div class="welcome" style="margin-bottom: 30px;">
        <h1>Welcome, <%= session.getAttribute("admin") %></h1>
        <p>Grievance Management System Control Panel</p>
    </div>

    <div class="main-action-card" onclick="showCategories()">
        <h2>📂 View Grievances</h2>
        <p style="margin-top: 10px; opacity: 0.9;">Click to expand categories</p>
    </div>

    <div class="category-section" id="categorySection">
        
        <a href="ViewFaculty.jsp" class="type-card">
            <h3>Faculty &amp; Academics</h3>
            <p>Issues related to staff and courses</p>
        </a>

        <a href="ViewCampusComplaint.jsp" class="type-card">
            <h3>Campus &amp; Life</h3>
            <p>Hostel, Food, and Infrastructure</p>
        </a>

        <a href="ViewBullying.jsp" class="type-card urgent">
            <h3>Bullying/Harassment</h3>
            <p>Priority safety concerns</p>
        </a>

    </div>

    <a href="logout.jsp" class="logout-link">Secure Logout</a>
</div>

<script>
    function showCategories() {
        const section = document.getElementById('categorySection');
        section.style.display = 'grid'; // Changes from none to grid
        
        // Optional: Smoothly scroll down to the categories
        window.scrollTo({
            top: section.offsetTop,
            behavior: 'smooth'
        });
    }
</script>

</body>
</html>