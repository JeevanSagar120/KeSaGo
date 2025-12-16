package com.KeSaGo.Files;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/viewRestaurant")
public class viewRestaurant extends HttpServlet {
	
	public void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		String phno = req.getParameter("phno");
		String query = "select * from restaurants where phno = ?";
		
		try {
			Class.forName(DBUtil.className);
			Connection connection = DriverManager.getConnection(DBUtil.url,DBUtil.name,DBUtil.pass);
			PreparedStatement psmt = connection.prepareStatement(query);
			psmt.setString(1, phno);
			ResultSet rs = psmt.executeQuery();
			Restaurant r = null;
			if(rs.next()) {
				int id = Integer.parseInt(rs.getString(1));
				String name = rs.getString(2);
				String phno1 = rs.getString(3);
				String email = rs.getString(4);
				String password = rs.getString(5);
				String address = rs.getString(6);
				String dateJoined = rs.getString(7);
				String img = rs.getString(8);
				String desc = rs.getString(9);
				String type = rs.getString(10);
				String status = rs.getString(11);
				r = new Restaurant(id, name, phno1, email, password, address, dateJoined, img , desc , type,status);
			}
			
			req.setAttribute("r", r);
			req.getRequestDispatcher("viewRestaurant.jsp").forward(req, resp);
		} catch (Exception e) {
			// TODO: handle exception
		}
	}
}
