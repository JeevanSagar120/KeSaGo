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

@WebServlet("/deleteUser")
public class deleteUser extends HttpServlet{
	public void service(HttpServletRequest request , HttpServletResponse response) {
		String phno = request.getParameter("phno");
		String query = "DELETE FROM users WHERE phno = ?";
		
		try {
			Class.forName(DBUtil.className);
			Connection connection = DriverManager.getConnection(DBUtil.url,DBUtil.name,DBUtil.pass);
			PreparedStatement psmt = connection.prepareStatement(query);
			psmt.setString(1, phno);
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
