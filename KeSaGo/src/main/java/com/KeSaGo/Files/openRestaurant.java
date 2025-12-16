package com.KeSaGo.Files;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/openRestaurant")
public class openRestaurant extends HttpServlet	{
	public  void service(HttpServletRequest request , HttpServletResponse response) {
		String query = " Select * from Restaurants where id = ?";
		String query2 = "Select * from food where rest_ID = ?";
		try {
			int id = Integer.parseInt(request.getParameter("id"));
			Class.forName(DBUtil.className);
			Connection connection = DriverManager.getConnection(DBUtil.url,DBUtil.name,DBUtil.pass );
			PreparedStatement psmt = connection.prepareStatement(query);
			psmt.setInt(1, id);
			ResultSet rs = psmt.executeQuery();
			if(rs.next()) {
				int id2 = Integer.parseInt(rs.getString(1));
				String name = rs.getString(2);
				String phno = rs.getString(3);
				String email= rs.getString(4);
				String password= rs.getString(5);
				String address= rs.getString(6);
			    String date= rs.getString(7);
				String img= rs.getString(8);
				String desc= rs.getString(9);
				String type= rs.getString(10);
				String status = rs.getString(11);
				
				Restaurant r = new Restaurant(id, name, phno, email, password, address, date, img, desc, type,status);
				request.setAttribute("restaurant", r);
				PreparedStatement psmt2 = connection.prepareStatement(query2);
				psmt2.setInt(1, id);
				ResultSet rs2 = psmt2.executeQuery();
				if(rs2.next()) {
					int fid = Integer.parseInt(rs2.getString(1));
					String fname = rs2.getString(2);
					String ftype = rs2.getString(3);
					String price = rs2.getString(4);
					String rest_ID = rs2.getString(5);
					String fimage  = rs2.getString(6);
					
					Food f = new Food(fid, fname, ftype, price, fid, fimage);
					request.setAttribute("food",f );
				}
				request.getRequestDispatcher("openRestaurant.jsp").forward(request, response);
			}else {
				request.getRequestDispatcher("main.jsp").include(request, response);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
	}
}
