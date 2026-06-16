<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>System Login | Class Registration</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        :root {
            /* 🌌 පසුබිම් පින්තූරය (Unsplash Premium Coding Wallpaper) */
            --bg-image: url('https://images.unsplash.com/photo-1555066931-4365d14bab8c?q=80&w=1920&auto=format&fit=crop');
            --card-glass: rgba(15, 23, 42, 0.45); /* තව ටිකක් transparent කලා පින්තූරය පේන්න */
            --card-border: rgba(255, 255, 255, 0.08);
            --accent-blue: #38bdf8;
            --accent-purple: #a855f7;
        }

        body {
            font-family: 'Poppins', sans-serif;
            margin: 0; padding: 0;
            background: linear-gradient(rgba(15, 23, 42, 0.75), rgba(30, 27, 75, 0.85)), var(--bg-image);
            background-size: cover;
            background-position: center;
            background-attachment: fixed;
            color: #f8fafc;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        /* ✨ Glassmorphic Login Card */
        .login-container {
            width: 380px;
            padding: 45px 40px;
            background: var(--card-glass);
            backdrop-filter: blur(20px); /* පිටුපස පින්තූරය Blur කරන සුපිරිම Effect එක */
            -webkit-backdrop-filter: blur(20px);
            border: 1px solid var(--card-border);
            border-radius: 28px;
            box-shadow: 0 30px 60px rgba(0,0,0,0.6), inset 0 1px 0 rgba(255,255,255,0.1);
            position: relative;
        }

        /* 🔮 Top Neon Glow Line */
        .login-container::before {
            content: '';
            position: absolute;
            top: 0; left: 10%; width: 80%; height: 3px;
            background: linear-gradient(to right, var(--accent-blue), var(--accent-purple));
            box-shadow: 0 0 20px var(--accent-purple);
        }

        h2 {
            text-align: center;
            margin-top: 0; margin-bottom: 8px;
            font-size: 30px; font-weight: 700;
            letter-spacing: -0.5px;
            background: linear-gradient(to right, #38bdf8, #c084fc);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .subtitle {
            text-align: center;
            color: #94a3b8;
            font-size: 12px;
            margin-bottom: 40px;
            text-transform: uppercase;
            letter-spacing: 2px;
            font-weight: 500;
        }

        .form-group {
            margin-bottom: 25px;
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

        input[type="text"], input[type="password"] {
            width: 100%;
            padding: 14px 16px;
            background: rgba(15, 23, 42, 0.6);
            border: 1px solid rgba(255,255,255,0.1);
            border-radius: 14px;
            box-sizing: border-box;
            color: #fff;
            font-family: 'Poppins', sans-serif;
            font-size: 14px;
            transition: all 0.3s ease;
        }

        input[type="text"]:focus, input[type="password"]:focus {
            outline: none;
            border-color: var(--accent-blue);
            box-shadow: 0 0 15px rgba(56, 189, 248, 0.25);
            background: rgba(15, 23, 42, 0.8);
        }

        .btn-login {
            background: linear-gradient(135deg, #2563eb 0%, #7c3aed 100%);
            color: white;
            padding: 15px;
            width: 100%;
            border: none;
            border-radius: 14px;
            cursor: pointer;
            font-size: 15px;
            font-weight: 600;
            letter-spacing: 0.5px;
            transition: all 0.3s ease;
            box-shadow: 0 10px 20px rgba(124, 58, 237, 0.25);
            margin-top: 10px;
        }

        .btn-login:hover {
            transform: translateY(-2px);
            box-shadow: 0 15px 30px rgba(124, 58, 237, 0.45);
            background: linear-gradient(135deg, #3b82f6 0%, #8b5cf6 100%);
        }

        .error-msg {
            background: rgba(244, 63, 94, 0.15);
            color: #f43f5e;
            border: 1px solid rgba(244, 63, 94, 0.25);
            padding: 12px;
            border-radius: 10px;
            font-size: 13px;
            text-align: center;
            margin-bottom: 25px;
            font-weight: 500;
        }
    </style>
</head>
<body>

    <div class="login-container">
        <h2>System Login</h2>
        <div class="subtitle">Admin Portal Access</div>

        <% if (request.getAttribute("error") != null) { %>
            <div class="error-msg"><%= request.getAttribute("error") %></div>
        <% } %>

        <form action="LoginServlet" method="POST">
            <div class="form-group">
                <label>Username / Email</label>
                <input type="text" name="username" placeholder="Enter admin username" required>
            </div>

            <div class="form-group">
                <label>Password</label>
                <input type="password" name="password" placeholder="••••••••" required>
            </div>

            <button type="submit" class="btn-login">Sign In</button>
        </form>
    </div>

</body>
</html>