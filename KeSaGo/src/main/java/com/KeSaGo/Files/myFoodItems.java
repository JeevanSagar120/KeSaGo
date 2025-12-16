package com.KeSaGo.Files;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.mysql.cj.xdevapi.Result;

@WebServlet("/myFoodItems")
public class myFoodItems extends HttpServlet{
	public void service(HttpServletRequest request ,HttpServletResponse response) {
		int id = Integer.parseInt(request.getParameter("id"));
		
		List<Food> foodList = new ArrayList<Food>();
		
		String query = " Select * from food where rest_ID = ?";
		try {
			Class.forName(DBUtil.className);
			Connection connection = DriverManager.getConnection(DBUtil.url,DBUtil.name,DBUtil.pass);
			PreparedStatement psmt = connection.prepareStatement(query);
			psmt.setInt(1, id);
			ResultSet rs = psmt.executeQuery();
			
			while(rs.next()) {
				int id2 = Integer.parseInt(rs.getString(1));
				String name = rs.getString(2);
				String type = rs.getString(3);
				String price = rs.getString(4);
				int restId = Integer.parseInt(rs.getString(5));
				String img = rs.getString(6);
				foodList.add(new Food(id2, name, type, price, restId , img));
				
			}
			if(!(foodList==null)) {
				request.setAttribute("foodList", foodList);
				request.getRequestDispatcher("foodItems.jsp").forward(request, response);
			}else {
				request.getRequestDispatcher("restaurantMain.jsp").include(request, response);
			}
			
		} catch (Exception e) {
			// TODO: handle exception
		}
	}
}
