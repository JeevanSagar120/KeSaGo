package com.KeSaGo.Files;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/editUser")
public class editUser extends HttpServlet{
	public void service(HttpServletRequest request , HttpServletResponse response) {
		String phno = request.getParameter("phno");
		List<User> userList = new ArrayList<User>();
		String query = "select * from users where phno = ?";
		try {
			Class.forName(DBUtil.className);
			Connection connection = DriverManager.getConnection(DBUtil.url,DBUtil.name,DBUtil.pass);
			PreparedStatement psmt = connection.prepareStatement(query);
			psmt.setString(1, phno);
			ResultSet rs = psmt.executeQuery();
			while(rs.next()) {
				int id = Integer.parseInt(rs.getString(1));
				String name = rs.getString(2);
				String phno1 = rs.getString(3);
				String dob = rs.getString(4);
				String email = rs.getString(5);
				String password = rs.getString(6);
				String RegisteredDate =  rs.getString(7);
				String img = rs.getString(8);
				String address = rs.getString(9);
				userList.add(new User(id,name,phno1,dob,email,password,img,address,RegisteredDate));
			}
			request.setAttribute("userList", userList);
			RequestDispatcher rd = request.getRequestDispatcher("editUser.jsp");
			rd.forward(request, response);
		} catch (Exception e) {
			e.printStackTrace();
		}
	}
}
