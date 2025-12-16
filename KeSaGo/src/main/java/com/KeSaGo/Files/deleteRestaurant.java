package com.KeSaGo.Files;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/deleteRestaurant")

public class deleteRestaurant extends HttpServlet{
	
	
	public void service(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		String phno = req.getParameter("phno");
		String Query = "delete from Restaurants where phno = ?";
		
		try {
			Class.forName(DBUtil.className);
			Connection connection = DriverManager.getConnection(DBUtil.url,DBUtil.name,DBUtil.pass);
			
			PreparedStatement psmt = connection.prepareStatement(Query);
			psmt.setString(1, phno);
			int x = psmt.executeUpdate();
			if(x>0) {
				List<Restaurant> restaurantList = DBUtil.getRestaurantList();
				req.setAttribute("restaurantList", restaurantList);
				req.getRequestDispatcher("restaurants.jsp").forward(req, res);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		
	}

}
