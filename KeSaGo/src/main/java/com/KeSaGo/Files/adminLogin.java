package com.KeSaGo.Files;

import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/adminlogin")
public class adminLogin extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String mail = request.getParameter("email");
        String pass = request.getParameter("password");

        try {
            Class.forName(DBUtil.className);
            Connection connection = DriverManager.getConnection(DBUtil.url, DBUtil.name, DBUtil.pass);

            String chkQuery = "SELECT * FROM admins WHERE email=? AND password=?";
            PreparedStatement psmt = connection.prepareStatement(chkQuery);
            psmt.setString(1, mail);
            psmt.setString(2, pass);

            ResultSet rs = psmt.executeQuery();

            if (rs.next()) {
                // ✅ Success → redirect to static HTML
                response.sendRedirect(request.getContextPath() + "/AdminDashboard.html");
            } else {
                // ❌ Failure → forward back to login with error
                request.setAttribute("error", "Email / Password is Wrong");
                request.getRequestDispatcher("/AdminLogin.jsp").forward(request, response);
            }

            rs.close();
            psmt.close();
            connection.close();

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Internal Server Error");
            request.getRequestDispatcher("/AdminLogin.jsp").forward(request, response);
        }
    }
}
