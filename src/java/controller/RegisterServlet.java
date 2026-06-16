package controller;

import connection.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.Student;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {

    // 🗑️ DELETE Operation (GET Request එකක් හරහා ක්‍රියාත්මක වේ)
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        
        if (action != null && action.equals("delete")) {
            int studentId = Integer.parseInt(request.getParameter("id"));
            try {
                Connection con = DBConnection.getConnection();
                String query = "DELETE FROM students WHERE id = ?";
                PreparedStatement pst = con.prepareStatement(query);
                pst.setInt(1, studentId);
                pst.executeUpdate();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        response.sendRedirect("viewStudents.jsp");
    }

    // ➕ ADD & ✏️ UPDATE Operations (POST Request එකක් හරහා ක්‍රියාත්මක වේ)
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        if (action == null) action = "add";
        
        String outputMessage = "";
        boolean isRedirect = false; // Update එක සාර්ථක වුණොත් පිටුව මාරු කිරීමට

        try {
            Connection con = DBConnection.getConnection();
            
            // Model (Student class) එකට දත්ත ඇතුළත් කිරීම
            Student student = new Student();
            student.setName(request.getParameter("student_name"));
            student.setEmail(request.getParameter("student_email"));
            student.setClassName(request.getParameter("class_name"));

            switch (action) {
                case "add":
                    // --- අලුත් ශිෂ්‍යයෙක් ඇතුළත් කිරීම ---
                    String insertQuery = "INSERT INTO students (student_name, email, class_name) VALUES (?, ?, ?)";
                    PreparedStatement pstInsert = con.prepareStatement(insertQuery);
                    pstInsert.setString(1, student.getName());
                    pstInsert.setString(2, student.getEmail());
                    pstInsert.setString(3, student.getClassName());
                    
                    if (pstInsert.executeUpdate() > 0) {
                        outputMessage = "🎉 Student Enrolled Successfully!";
                    }
                    break;

                case "update":
                    // --- ශිෂ්‍යයාගේ විස්තර වෙනස් කිරීම (Edit) ---
                    int sId = Integer.parseInt(request.getParameter("student_id"));
                    
                    String updateQuery = "UPDATE students SET student_name=?, email=?, class_name=? WHERE id=?";
                    PreparedStatement pstUpdate = con.prepareStatement(updateQuery);
                    pstUpdate.setString(1, student.getName());
                    pstUpdate.setString(2, student.getEmail());
                    pstUpdate.setString(3, student.getClassName());
                    pstUpdate.setInt(4, sId);
                    
                    if (pstUpdate.executeUpdate() > 0) {
                        isRedirect = true; // සාර්ථක නම් true වේ
                    }
                    break;
            }

        } catch (Exception e) {
            outputMessage = "System Error: " + e.getMessage();
        }

        // පියවර 2 හදන්න කිව්ව ප්‍රධානම Logic එක මෙතනයි තියෙන්නේ:
        if (isRedirect) {
            // Edit කරලා Save Changes එබුවම කෙලින්ම අප්ඩේට් වුණු ලිස්ට් එකටම රීඩිරෙක්ට් කරයි
            response.sendRedirect("viewStudents.jsp");
        } else {
            // සාමාන්‍ය ලියාපදිංචි කිරීමකදී මැසේජ් එකත් අරන් register.jsp එකේම නවතියි
            request.setAttribute("message", outputMessage);
            request.getRequestDispatcher("register.jsp").forward(request, response);
        }
    }
}