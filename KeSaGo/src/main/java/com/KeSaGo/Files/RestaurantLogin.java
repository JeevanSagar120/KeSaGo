package com.KeSaGo.Files;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/Restaurantlogin")
public class RestaurantLogin extends HttpServlet{
	public void service(HttpServletRequest request,HttpServletResponse response) {
		 String email = request.getParameter("email");
		 String password = request.getParameter("password");
		 String query = "select * from restaurants where email = ? and password = ?";
		 
		 try {
			Class.forName(DBUtil.className);
			Connection connection = DriverManager.getConnection(DBUtil.url,DBUtil.name,DBUtil.pass);
			PreparedStatement psmt = connection.prepareStatement(query);
			psmt.setString(1, email);
			psmt.setString(2, password);
			ResultSet rs = psmt.executeQuery();
			if(rs.next()) {
				int id = Integer.parseInt(rs.getString(1));
				String name = rs.getString(2);
				String phno = rs.getString(3);
				String email2= rs.getString(4);
				String password2= rs.getString(5);
				String address= rs.getString(6);
			    String date= rs.getString(7);
				String img= rs.getString(8);
				String desc= rs.getString(9);
				String type= rs.getString(10);
				String status = rs.getString(11);
				
				Restaurant r = new Restaurant(id, name, phno, email2, password2, address, date, img, desc, type,status);
				request.setAttribute("restaurant", r);

				request.getRequestDispatcher("restaurantMain.jsp").forward(request, response);
			}else {
				request.setAttribute("error", "Details Not Found");
				request.getRequestDispatcher("RestaurantLogin.jsp").include(request, response);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
	}
}
