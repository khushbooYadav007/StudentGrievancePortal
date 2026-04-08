<%-- header.jsp --%>
<style>
    /* Global Reset for the Header */
    .global-nav {
        width: 100%;
        background: #ffffff;
        padding: 0 8%;
        height: 75px;
        box-shadow: 0 2px 10px rgba(0,0,0,0.05);
        display: flex;
        justify-content: space-between;
        align-items: center;
        box-sizing: border-box;
        position: sticky;
        top: 0;
        z-index: 1000;
        font-family: 'Segoe UI', sans-serif;
    }

    .nav-logo {
        font-weight: 800;
        font-size: 1.5em;
        display: flex;
        align-items: center;
        color: #2c3e50;
        text-decoration: none;
    }

    .tag-gvmitm {
        font-size: 0.7em;
        background: #e1effe;
        color: #4A90E2;
        padding: 4px 10px;
        border-radius: 20px;
        margin-left: 12px;
        font-weight: 700;
        text-transform: uppercase;
    }

    .nav-menu {
        display: flex;
        align-items: center;
        gap: 25px;
    }

    .nav-menu a {
        text-decoration: none;
        color: #666;
        font-weight: 500;
        transition: all 0.3s ease;
    }

    .nav-menu a:hover {
        color: #4A90E2;
    }

    .btn-admin {
        border: 2px solid #4A90E2;
        color: #4A90E2 !important;
        padding: 8px 18px;
        border-radius: 8px;
        font-weight: 600 !important;
    }

    .btn-admin:hover {
        background: #4A90E2;
        color: white !important;
        transform: translateY(-2px);
    }
</style>

<header class="global-nav">
    <a href="index.jsp" class="nav-logo">
        StudentVoice <span class="tag-gvmitm">GVMITM</span>
    </a>
    <nav class="nav-menu">
        <a href="index.jsp">Home</a>
        <a href="TrackComplaint.jsp">Track Status</a>
        <a href="about.jsp">About</a>
        <a href="admin.jsp" class="btn-admin">Admin Login</a>
    </nav>
</header>