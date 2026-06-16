<%
    // Session එකේ adminUser කෙනෙක් නැත්නම් කෙලින්ම ලොගින් පිටුවට හරවා යැවීම
    if (session.getAttribute("adminUser") == null) {
        response.sendRedirect("login.jsp");
        return; // මෙතනින් එහාට පිටුවේ ඉතිරි කෝඩ් රන් වීම නවත්වයි
    }
%>
<%@page import="connection.DBConnection"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard | Class Registration</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        :root {
            --gradient-bg: linear-gradient(135deg, #0f172a 0%, #1e1b4b 100%);
            --card-glass: rgba(255, 255, 255, 0.05);
            --card-border: rgba(255, 255, 255, 0.1);
            --accent-blue: #38bdf8;
            --accent-purple: #a855f7;
            --accent-green: #10b981;
            --accent-amber: #f59e0b;
        }

        body {
            font-family: 'Poppins', sans-serif;
            margin: 0; padding: 0;
            background: var(--gradient-bg);
            color: #f8fafc;
            min-height: 100vh;
        }

       .container {
    max-width: 1200px;
    margin: 0 290px 40px auto; /* මැදට තිබ්බ එක දකුණෙන් 290px ඉඩ තියලා වමට කලා */
    padding: 40px 30px; /* උඩින් padding එකක් දැම්මා navbar එක ලෙවල් වෙන්න */
}

        .welcome-section {
            margin-bottom: 40px;
        }

        .welcome-section h2 {
            margin: 0; font-size: 32px; font-weight: 700;
            background: linear-gradient(to right, #38bdf8, #a855f7);
            -webkit-background-clip: text; -webkit-text-fill-color: transparent;
        }

        .welcome-section p {
            color: #94a3b8; margin-top: 5px; font-size: 14px;
        }

        /* 📊 Analytics Cards Grid */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 25px;
            margin-bottom: 50px;
        }

        .stat-card {
            background: var(--card-glass);
            backdrop-filter: blur(10px);
            border: 1px solid var(--card-border);
            padding: 25px;
            border-radius: 20px;
            position: relative;
            overflow: hidden;
            box-shadow: 0 15px 30px rgba(0,0,0,0.2);
        }

        .stat-card::before {
            content: ''; position: absolute; top: 0; left: 0; width: 100%; height: 4px;
        }
        .card-blue::before { background: var(--accent-blue); }
        .card-purple::before { background: var(--accent-purple); }
        .card-green::before { background: var(--accent-green); }
        .card-amber::before { background: var(--accent-amber); }

        .stat-card h4 {
            margin: 0; color: #94a3b8; font-size: 13px; text-transform: uppercase; letter-spacing: 1px;
        }

        .stat-card p {
            margin: 15px 0 0 0; font-size: 36px; font-weight: 700; line-height: 1;
        }

        .stat-card .desc {
            font-size: 12px; color: #64748b; margin-top: 8px;
        }

        /* 🚀 Quick Actions Section */
        .actions-section h3 {
            font-size: 20px; color: #cbd5e1; margin-bottom: 25px; font-weight: 600;
        }

        .action-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 30px;
        }

        .action-card {
            background: rgba(255, 255, 255, 0.02);
            border: 1px solid rgba(255, 255, 255, 0.05);
            padding: 30px;
            border-radius: 20px;
            text-align: center;
            transition: all 0.3s ease;
            text-decoration: none;
            color: inherit;
        }

        .action-card:hover {
            background: rgba(255, 255, 255, 0.07);
            border-color: var(--accent-blue);
            transform: translateY(-5px);
            box-shadow: 0 20px 40px rgba(0,0,0,0.3);
        }

        .action-icon {
            font-size: 40px; margin-bottom: 15px; display: inline-block;
        }

        .action-card h4 {
            margin: 0 0 10px 0; font-size: 18px; color: #f1f5f9;
        }

        .action-card p {
            margin: 0; font-size: 13px; color: #64748b; line-height: 1.5;
        }
    </style>
</head>
<body>

    <jsp:include page="navbar.jsp" />

    <%
        // ඩේටාබේස් එකෙන් දැනට ඉන්න මුළු සිසුන් ගණන ලයිව්ම ගණන් හැදීම (Live Count)
        int totalStudents = 0;
        try {
            Connection con = DBConnection.getConnection();
            String sql = "SELECT COUNT(*) FROM students";
            PreparedStatement pst = con.prepareStatement(sql);
            ResultSet rs = pst.executeQuery();
            if(rs.next()) {
                totalStudents = rs.getInt(1);
            }
        } catch(Exception e) {
            e.printStackTrace();
        }
    %>

    <div class="container">
        <div class="welcome-section">
            <h2>Welcome Back, Admin!</h2>
            <p>Here's what's happening with your classes today.</p>
        </div>

        <div class="stats-grid">
            <div class="stat-card card-blue">
                <h4>Total Students</h4>
                <p><%= totalStudents %></p>
                <div class="desc">Live active enrollments</div>
            </div>
            <div class="stat-card card-purple">
                <h4>Active Courses</h4>
                <p>03</p>
                <div class="desc">Java, MERN & Python</div>
            </div>
            <div class="stat-card card-green">
                <h4>Server Status</h4>
                <p style="color: var(--accent-green); font-size: 28px;">ONLINE</p>
                <div class="desc">Tomcat Server v9.0</div>
            </div>
            <div class="stat-card card-amber">
                <h4>Database</h4>
                <p style="color: var(--accent-amber); font-size: 28px;">CONNECTED</p>
                <div class="desc">MySQL DB via JDBC</div>
            </div>
        </div>

        <div class="actions-section">
            <h3>Quick Management Actions</h3>
            <div class="action-grid">
                
                <a href="register.jsp" class="action-card">
                    <span class="action-icon">📝</span>
                    <h4>Register New Student</h4>
                    <p>Enroll a new student to a specific batch and save details into the master database.</p>
                </a>

                <a href="viewStudents.jsp" class="action-card">
                    <span class="action-icon">📋</span>
                    <h4>Manage Student Records</h4>
                    <p>View all registered students, modify profiles (Edit) or remove students (Delete) from the system.</p>
                </a>

            </div>
        </div>
    </div>

</body>
</html>