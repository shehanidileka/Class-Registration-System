<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Student Profile</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Poppins', sans-serif; margin: 0; background: linear-gradient(135deg, #0f172a 0%, #1e1b4b 100%); color: #f8fafc; min-height: 100vh; }
        .container {
    max-width: 500px;
    margin: 80px 320px auto auto; /* දකුණු පැත්තෙන් Navbar එකට ඉඩ තැබීම */
    padding: 0 20px;
}
        .panel { background: rgba(255, 255, 255, 0.05); border: 1px solid rgba(255, 255, 255, 0.1); padding: 35px; border-radius: 20px; }
        h3 { color: #f59e0b; margin-top: 0; border-bottom: 1px solid rgba(245, 158, 11, 0.2); padding-bottom: 12px; }
        label { font-size: 13px; display: block; margin-bottom: 8px; color: #cbd5e1; }
        input[type="text"], input[type="email"], select { width: 100%; padding: 13px; margin-bottom: 22px; background: rgba(15, 23, 42, 0.6); border: 1px solid rgba(255,255,255,0.1); border-radius: 10px; box-sizing: border-box; color: #fff; }
        .btn-update { background: linear-gradient(135deg, #f59e0b 0%, #ea580c 100%); color: white; padding: 15px; width: 100%; border: none; border-radius: 10px; cursor: pointer; font-size: 15px; font-weight: 600; }
    </style>
</head>
<body>

    <jsp:include page="navbar.jsp" />

    <div class="container">
        <div class="panel">
            <h3>✏️ Edit Student Profile</h3>
            
            <form action="RegisterServlet" method="POST">
                <input type="hidden" name="action" value="update">
                <input type="hidden" name="student_id" value="<%= request.getParameter("id") %>">

                <label>Student Name:</label>
                <input type="text" name="student_name" value="<%= request.getParameter("name") %>" required>

                <label>Email Address:</label>
                <input type="email" name="student_email" value="<%= request.getParameter("email") %>" required>

                <label>Class Batch:</label>
                <select name="class_name">
                    <option value="Java Programming" <%= "Java Programming".equals(request.getParameter("class")) ? "selected" : "" %>>Java Programming</option>
                    <option value="Web Development (MERN)" <%= "Web Development (MERN)".equals(request.getParameter("class")) ? "selected" : "" %>>Web Development (MERN)</option>
                    <option value="Python for AI" <%= "Python for AI".equals(request.getParameter("class")) ? "selected" : "" %>>Python for AI</option>
                </select>

                <button type="submit" class="btn-update">Save Changes</button>
            </form>
        </div>
    </div>

</body>
</html>