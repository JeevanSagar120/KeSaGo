package com.KeSaGo.Files;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/updateUser")
public class updateUser extends HttpServlet{
	public void service(HttpServletRequest request, HttpServletResponse response) {
		int id = Integer.parseInt(request.getParameter("id"));
		String name = request.getParameter("name");
		String dob = request.getParameter("dob");
		String phno =  request.getParameter("phno");
		String email = request.getParameter("email");
		String password = request.getParameter("password");
		String address = request.getParameter("address");
		String query = "update users set name = ? , dob = ? , phno =? , email = ?, address = ? ,password =? where id =? ";
		try {
			Class.forName(DBUtil.className);
			Connection connection = DriverManager.getConnection(DBUtil.url,DBUtil.name,DBUtil.pass);
			PreparedStatement psmt = connection.prepareStatement(query);
			psmt.setString(1, name);
			psmt.setString(2, dob);
			psmt.setString(3, phno);
			psmt.setString(4, email);
			psmt.setString(5, address);
			psmt.setString(6, password);
			psmt.setInt(7,id );
			
			int x = psmt.executeUpdate();
			if(x>0) {
				List<User> usersList = DBUtil.getUsers();
				request.setAttribute("usersList", usersList);
				RequestDispatcher rd = request.getRequestDispatcher("Users.jsp");
				rd.forward(request, response);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
	}
}
