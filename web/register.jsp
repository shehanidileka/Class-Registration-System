<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Register Student | Class Registration</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        :root {
            /* 🌌 පසුබිම් පින්තූරය (Premium Abstract Technology Wallpaper) */
            --bg-image: url('https://images.unsplash.com/photo-1618005182384-a83a8bd57fbe?q=80&w=1920&auto=format&fit=crop');
            --card-glass: rgba(15, 23, 42, 0.45);
            --card-border: rgba(255, 255, 255, 0.08);
            --accent-blue: #38bdf8;
            --accent-purple: #a855f7;
        }

        body {
            font-family: 'Poppins', sans-serif;
            margin: 0; padding: 0;
            /* පින්තූරය උඩින් කළු පැහැති තට්ටුවක් (Overlay) දැමීම */
            background: linear-gradient(rgba(15, 23, 42, 0.8), rgba(30, 27, 75, 0.85)), var(--bg-image);
            background-size: cover;
            background-position: center;
            background-attachment: fixed;
            color: #f8fafc;
            min-height: 100vh;
        }

        /* 📐 දකුණු පැත්තේ තියෙන Navbar එකට ඉඩ තැබීම */
        .container {
            max-width: 500px;
            margin: 80px 320px auto auto;
            padding: 0 20px;
        }

        /* ✨ Glassmorphic Registration Card */
        .panel {
            background: var(--card-glass);
            backdrop-filter: blur(20px);
            -webkit-backdrop-filter: blur(20px);
            border: 1px solid var(--card-border);
            padding: 40px;
            border-radius: 24px;
            box-shadow: 0 30px 60px rgba(0,0,0,0.5), inset 0 1px 0 rgba(255,255,255,0.1);
        }

        h3 {
            color: #38bdf8;
            margin-top: 0;
            margin-bottom: 25px;
            border-bottom: 1px solid rgba(56, 189, 248, 0.15);
            padding-bottom: 15px;
            font-size: 22px;
            font-weight: 600;
        }

        label {
            font-size: 12px;
            display: block;
            margin-bottom: 8px;
            color: #94a3b8;
            font-weight: 500;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        input[type="text"], input[type="email"], select {
            width: 100%;
            padding: 14px 16px;
            margin-bottom: 25px;
            background: rgba(15, 23, 42, 0.6);
            border: 1px solid rgba(255,255,255,0.1);
            border-radius: 12px;
            box-sizing: border-box;
            color: #fff;
            font-family: 'Poppins', sans-serif;
            font-size: 14px;
            transition: all 0.3s ease;
        }

        input[type="text"]:focus, input[type="email"]:focus, select:focus {
            outline: none;
            border-color: var(--accent-blue);
            box-shadow: 0 0 15px rgba(56, 189, 248, 0.25);
            background: rgba(15, 23, 42, 0.8);
        }

        /* Select Dropdown එක ඇතුළේ තියෙන Options වල Background එක කළු කිරීම (නැත්නම් සුදු පාටට පෙනෙයි) */
        select option {
            background: #1e1b4b;
            color: #fff;
        }

        .btn-submit {
            background: linear-gradient(135deg, #3b82f6 0%, #8b5cf6 100%);
            color: white;
            padding: 15px;
            width: 100%;
            border: none;
            border-radius: 12px;
            cursor: pointer;
            font-size: 15px;
            font-weight: 600;
            letter-spacing: 0.5px;
            transition: all 0.3s ease;
            box-shadow: 0 10px 20px rgba(139, 92, 246, 0.25);
        }

        .btn-submit:hover {
            transform: translateY(-2px);
            box-shadow: 0 15px 30px rgba(139, 92, 246, 0.45);
        }

        .msg-box {
            text-align: center;
            font-weight: 500;
            margin-bottom: 25px;
            padding: 12px;
            border-radius: 10px;
            font-size: 14px;
            background: rgba(16, 185, 129, 0.15);
            color: #10b981;
            border: 1px solid rgba(16, 185, 129, 0.25);
        }
    </style>
</head>
<body>

    <%
        if (session.getAttribute("adminUser") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
    %>

    <jsp:include page="navbar.jsp" />

    <div class="container">
        <div class="panel">
            <h3>📝 Student Registration Form</h3>
            
            <% if (request.getAttribute("message") != null) { %>
                <div class="msg-box"><%= request.getAttribute("message") %></div>
            <% } %>
            
            <form action="RegisterServlet" method="POST">
                <input type="hidden" name="action" value="add">
                
                <label>Student Full Name</label>
                <input type="text" name="student_name" placeholder="Kamal Silva" required>
                
                <label>Email Address</label>
                <input type="email" name="student_email" placeholder="kamal@gmail.com" required>
                
                <label>Select Class Batch</label>
                <select name="class_name">
                    <option value="Java Programming">Java Programming</option>
                    <option value="Web Development (MERN)">Web Development (MERN)</option>
                    <option value="Python for AI">Python for AI</option>
                </select>
                
                <button type="submit" class="btn-submit">Enroll Student</button>
            </form>
        </div>
    </div>

</body>
</html>