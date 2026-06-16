<%@page contentType="text/html" pageEncoding="UTF-8"%>
<style>
    .navbar {
        position: fixed; top: 0; right: 0; width: 260px; height: 100vh;
        background: rgba(255, 255, 255, 0.03); backdrop-filter: blur(20px);
        border-left: 1px solid rgba(255, 255, 255, 0.1); padding: 40px 20px;
        box-sizing: border-box; display: flex; flex-direction: column;
        justify-content: space-between; /* බටන් ටික උඩටත් Logout එක යටටත් කරන්න */
        z-index: 1000;
    }
    .navbar-brand {
        font-size: 20px; font-weight: 700;
        background: linear-gradient(to right, #38bdf8, #a855f7);
        -webkit-background-clip: text; -webkit-text-fill-color: transparent;
        text-decoration: none; display: block; line-height: 1.4;
    }
    .navbar-links { display: flex; flex-direction: column; width: 100%; gap: 15px; margin-top: 5px; }
    .navbar-links a {
        color: #94a3b8; text-decoration: none; font-size: 14px; font-weight: 500;
        padding: 14px 18px; border-radius: 12px; transition: all 0.3s ease; display: block;
        border: 1px solid transparent;
    }
    .navbar-links a:hover {
        color: #38bdf8; background: rgba(56, 189, 248, 0.08);
        border-color: rgba(56, 189, 248, 0.2); padding-left: 25px;
    }
    /* 🚪 Logout Button Style */
    .btn-logout {
        color: #f43f5e !important;
        background: rgba(244, 63, 94, 0.05);
        border: 1px solid rgba(244, 63, 94, 0.1) !important;
    }
    .btn-logout:hover {
        background: rgba(244, 63, 94, 0.15) !important;
        border-color: rgba(244, 63, 94, 0.3) !important;
        padding-left: 25px;
    }
</style>

<div class="navbar">
    <div style="width: 100%;">
        <a href="dashboard.jsp" class="navbar-brand">🎓 Class<br>Registration</a>
        <div class="navbar-links" style="margin-top: 40px;">
            <a href="dashboard.jsp">📊 Dashboard</a>
            <a href="register.jsp">📝 Register Student</a>
            <a href="viewStudents.jsp">📋 View Student List</a>
        </div>
    </div>
    
    <div class="navbar-links" style="width: 100%;">
        <a href="LogoutServlet" class="btn-logout">🚪 Logout</a>
    </div>
</div>