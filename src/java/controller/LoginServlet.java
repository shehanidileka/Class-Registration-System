package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String user = request.getParameter("username");
        String pass = request.getParameter("password");

        // ඇසයින්මන්ට් එකක් නිසා සරලවම Hardcoded Username & Password එකක් චෙක් කිරීම
        // (ඕනනම් ඔයාට ගැලපෙන නමක් සහ පාස්වර්ඩ් එකක් මෙතනට දෙන්න)
        if (user.equals("admin") && pass.equals("admin123")) {
            
            // ලොගින් එක හරි නම් Session එකක් ස්ටාර්ට් කරනවා (ආරක්ෂාව සඳහා)
            HttpSession session = request.getSession();
            session.setAttribute("adminUser", user);
            
            // කෙලින්ම සිසුන් ලැයිස්තුව බලන්න ඇතුළට එක්කන් යනවා
            response.sendRedirect("dashboard.jsp");
        } else {
            // වැරදි නම් ආපහු ලොගින් පිටුවටම යවලා Error මැසේජ් එකක් දෙනවා
            request.setAttribute("error", "❌ Invalid Username or Password!");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}