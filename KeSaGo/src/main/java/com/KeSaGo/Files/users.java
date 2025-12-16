package com.KeSaGo.Files;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/users")
public class users extends HttpServlet{
		public void service (HttpServletRequest request , HttpServletResponse response) {
			try {
				List<User> usersList= DBUtil.getUsers();
				request.setAttribute("usersList",usersList);
				RequestDispatcher rd = request.getRequestDispatcher("Users.jsp");
				rd.forward(request, response);
				
			} catch (Exception e) {
				e.printStackTrace();
			}
		}
}
