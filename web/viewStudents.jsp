<%@page import="connection.DBConnection"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Enrolled Students | Admin Management</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    
    <script src="https://cdnjs.cloudflare.com/ajax/libs/html2pdf.js/0.10.1/html2pdf.bundle.min.js"></script>

    <style>
        :root {
            /* 🌌 පසුබිම් පින්තූරය (Premium Coding Class / Computer Lab Background) */
            --bg-image: url('https://images.unsplash.com/photo-1517245386807-bb43f82c33c4?q=80&w=1920&auto=format&fit=crop');
            --card-glass: rgba(15, 23, 42, 0.55); /* ටේබල් එක පිටුපස තව ටිකක් අඳුරු කළා */
            --card-border: rgba(255, 255, 255, 0.08);
            --accent-blue: #38bdf8;
            --accent-purple: #a855f7;
        }

        body { 
            font-family: 'Poppins', sans-serif; 
            margin: 0; padding: 0;
            /* පින්තූරය උඩින් අඳුරු Overlay එකක් දමා පින්තූරය ලස්සනට බ්ලෙන්ඩ් කිරීම */
            background: linear-gradient(rgba(15, 23, 42, 0.82), rgba(30, 27, 75, 0.88)), var(--bg-image);
            background-size: cover;
            background-position: center;
            background-attachment: fixed;
            color: #f8fafc; 
            min-height: 100vh; 
        }

        /* 📐 දකුණු පැත්තේ තියෙන Navbar එකට ඉඩ තැබීම */
        .container { max-width: 950px; margin: 80px 290px auto auto; padding: 0 20px; }
        
        /* ✨ Glassmorphic Table Container Panel */
        .panel { 
            background: var(--card-glass); 
            backdrop-filter: blur(20px); 
            -webkit-backdrop-filter: blur(20px);
            border: 1px solid var(--card-border); 
            padding: 35px; 
            border-radius: 24px; 
            box-shadow: 0 30px 60px rgba(0,0,0,0.5), inset 0 1px 0 rgba(255,255,255,0.05);
        }
        
        /* 🎛️ Management Toolbar (Search & Export) */
        .toolbar { display: flex; justify-content: space-between; align-items: center; margin-bottom: 25px; gap: 15px; }
        h3 { color: #a855f7; margin: 0; padding-bottom: 0; font-weight: 600; font-size: 22px; }
        
        .search-input { 
            background: rgba(15, 23, 42, 0.6); border: 1px solid rgba(255,255,255,0.1); 
            padding: 10px 18px; border-radius: 12px; color: #fff; font-family: 'Poppins', sans-serif; 
            font-size: 14px; width: 250px; transition: 0.3s;
        }
        .search-input:focus { outline: none; border-color: #38bdf8; box-shadow: 0 0 10px rgba(56, 189, 248, 0.25); }
        
        .btn-pdf { 
            background: linear-gradient(135deg, #10b981 0%, #059669 100%); color: white; 
            padding: 10px 18px; border: none; border-radius: 12px; cursor: pointer; 
            font-size: 13px; font-weight: 600; transition: 0.3s; display: flex; align-items: center; gap: 8px;
            box-shadow: 0 5px 15px rgba(16, 185, 129, 0.2);
        }
        .btn-pdf:hover { transform: translateY(-2px); box-shadow: 0 8px 20px rgba(16, 185, 129, 0.4); }

        /* 📋 Table Styles */
        .crud-table { width: 100%; border-collapse: collapse; text-align: left; font-size: 14px; }
        .crud-table th { background: rgba(255,255,255,0.04); padding: 16px 14px; color: #38bdf8; font-weight: 500; border-bottom: 2px solid rgba(255,255,255,0.05); }
        .crud-table td { padding: 16px 14px; border-bottom: 1px solid rgba(255,255,255,0.05); color: #e2e8f0; }
        .crud-table tr:hover { background: rgba(255,255,255,0.02); }
        
        .btn-action { padding: 6px 14px; border: none; border-radius: 8px; cursor: pointer; font-weight: 500; font-size: 12px; text-decoration: none; display: inline-block; transition: 0.2s; }
        .btn-edit { background: rgba(245, 158, 11, 0.15); color: #f59e0b; border: 1px solid rgba(245, 158, 11, 0.2); margin-right: 5px; }
        .btn-edit:hover { background: #f59e0b; color: #000; transform: scale(1.05); }
        .btn-delete { background: rgba(244, 63, 94, 0.15); color: #f43f5e; border: 1px solid rgba(244, 63, 94, 0.2); }
        .btn-delete:hover { background: #f43f5e; color: #fff; transform: scale(1.05); }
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
        <div class="panel" id="printArea">
            
            <div class="toolbar" data-html2canvas-ignore="true">
                <h3>📋 Enrolled Student Records</h3>
                
                <div style="display: flex; gap: 10px;">
                    <input type="text" id="searchBar" class="search-input" onkeyup="filterStudents()" placeholder="🔍 Search student name...">
                    
                    <button class="btn-pdf" onclick="exportToPDF()">📥 Export Report</button>
                </div>
            </div>
            
            <table class="crud-table" id="studentTable">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Class</th>
                        <th data-html2canvas-ignore="true">Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        try {
                            Connection con = DBConnection.getConnection();
                            String sql = "SELECT * FROM students";
                            PreparedStatement pst = con.prepareStatement(sql);
                            ResultSet rs = pst.executeQuery();
                            
                            while(rs.next()) {
                                String id = rs.getString("id");
                                String name = rs.getString("student_name");
                                String email = rs.getString("email");
                                String className = rs.getString("class_name");
                    %>
                    <tr>
                        <td><%= id %></td>
                        <td class="student-name"><%= name %></td>
                        <td><%= email %></td>
                        <td><%= className %></td>
                        <td data-html2canvas-ignore="true">
                            <a href="editStudent.jsp?id=<%= id %>&name=<%= java.net.URLEncoder.encode(name, "UTF-8") %>&email=<%= email %>&class=<%= java.net.URLEncoder.encode(className, "UTF-8") %>" class="btn-action btn-edit">Edit</a>
                            <a href="RegisterServlet?action=delete&id=<%= id %>" class="btn-action btn-delete" onclick="return confirm('Delete this record?')">Delete</a>
                        </td>
                    </tr>
                    <%
                            }
                        } catch(Exception e) {
                            out.print("<tr><td colspan='5'>Error loading data: " + e.getMessage() + "</td></tr>");
                        }
                    %>
                </tbody>
            </table>
        </div>
    </div>

    <script>
        // Live Search
        function filterStudents() {
            let input = document.getElementById('searchBar').value.toLowerCase();
            let table = document.getElementById('studentTable');
            let tr = table.getElementsByTagName('tr');

            for (let i = 1; i < tr.length; i++) {
                let nameTd = tr[i].getElementsByClassName('student-name')[0];
                if (nameTd) {
                    let nameValue = nameTd.textContent || nameTd.innerText;
                    if (nameValue.toLowerCase().indexOf(input) > -1) {
                        tr[i].style.display = "";
                    } else {
                        tr[i].style.display = "none";
                    }
                }
            }
        }

        // PDF Export
        function exportToPDF() {
            const element = document.getElementById('printArea');
            const options = {
                margin:       10,
                filename:     'Student_Enrollment_Report.pdf',
                image:        { type: 'jpeg', quality: 0.98 },
                html2canvas:  { scale: 2, logging: false },
                jsPDF:        { unit: 'mm', format: 'a4', orientation: 'landscape' }
            };
            html2pdf().set(options).from(element).save();
        }
    </script>
</body>
</html>