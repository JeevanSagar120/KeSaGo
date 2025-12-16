package com.KeSaGo.Files;

import java.util.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.mysql.cj.Session;


@WebServlet("/main")
public class main extends HttpServlet {
	
	public void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String phno = (String) request.getAttribute("phno");
		String query = "select * from users where phno = ?";
		List<Restaurant> list = DBUtil.getRestaurantList();
		try {
			Class.forName(DBUtil.className);
			Connection connection = DriverManager.getConnection(DBUtil.url,DBUtil.name,DBUtil.pass);
			PreparedStatement psmt = connection.prepareStatement(query);
			psmt.setString(1, phno);
			ResultSet rs = psmt.executeQuery();
			if(rs.next()) {
				int id = Integer.parseInt(rs.getString(1));
				String name = rs.getString(2);
				String phno2 = rs.getString(3);
				String dob = rs.getString(4);
				String email = rs.getString(5);
				String password = rs.getString(6);
				String RegisteredDate =  rs.getString(7);
				String img = rs.getString(8);
				String address = rs.getString(9);

				User user = new User(id,name,phno2,dob,email,password,img,address,RegisteredDate);
				request.setAttribute("user", user);
				request.setAttribute("restlist", list);
				request.getRequestDispatcher("main.jsp").forward(request, response);
			}else {
				request.getRequestDispatcher("details.jsp").forward(request, response);
			}
		} catch (Exception e) {
			// TODO: handle exception
		}
	}
}
