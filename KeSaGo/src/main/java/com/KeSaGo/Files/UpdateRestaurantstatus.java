package com.KeSaGo.Files;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/UpdateRestaurantstatus")
public class UpdateRestaurantstatus extends HttpServlet {
    public void service(HttpServletRequest request, HttpServletResponse response) {
        int id = Integer.parseInt(request.getParameter("id"));
        String status = request.getParameter("status");

        String updateQuery = "UPDATE restaurants SET status=? WHERE id=?";
        String fetchQuery = "SELECT * FROM restaurants WHERE id=?";

        try {
            Class.forName(DBUtil.className);
            Connection con = DriverManager.getConnection(DBUtil.url, DBUtil.name, DBUtil.pass);

            // Update status
            PreparedStatement ps1 = con.prepareStatement(updateQuery);
            ps1.setString(1, status);
            ps1.setInt(2, id);
            ps1.executeUpdate();

            // Fetch updated restaurant
            PreparedStatement ps2 = con.prepareStatement(fetchQuery);
            ps2.setInt(1, id);
            ResultSet rs = ps2.executeQuery();

            if (rs.next()) {
                Restaurant r = new Restaurant(
                        rs.getInt(1),  // id
                        rs.getString(2), // name
                        rs.getString(3), // phno
                        rs.getString(4), // email
                        rs.getString(5), // pass
                        rs.getString(6), // address
                        rs.getString(7), // date
                        rs.getString(8), // img
                        rs.getString(9), // desc
                        rs.getString(10), // type
                        rs.getString(11)  // status
                );

                request.setAttribute("restaurant", r);

                request.getRequestDispatcher("restaurantMain.jsp")
                       .forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}