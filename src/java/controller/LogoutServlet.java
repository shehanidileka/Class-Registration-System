package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/LogoutServlet")
public class LogoutServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // දැනට තියෙන Session එක ලබා ගැනීම
        HttpSession session = request.getSession(false);
        
        if (session != null) {
            session.invalidate(); // Session එක සම්පූර්ණයෙන්ම මකා දැමීම
        }
        
        // ආපහු ලොගින් පිටුවට රීඩිරෙක්ට් කිරීම
        response.sendRedirect("login.jsp");
    }
}