package com.KeSaGo.Files;

import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.RequestDispatcher;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/home")
public class userLogin extends HttpServlet{
	
	public void service (HttpServletRequest request , HttpServletResponse response) {
		
		try {
			
			
			String password = request.getParameter("password");
			String  mail = request.getParameter("email");
			PrintWriter pr = response.getWriter();
			
			Class.forName(DBUtil.className);
			Connection connection = DriverManager.getConnection(DBUtil.url,DBUtil.name,DBUtil.pass);
			String chkQuery = "select * from users where email = ? and password = ? ";
			PreparedStatement psmt1 = connection.prepareStatement(chkQuery);
			psmt1.setString(1, mail);
			psmt1.setString(2, password);
			ResultSet rs = psmt1.executeQuery();
			if(rs.next()) {
				String phno = rs.getString("phno");
				request.setAttribute("phno",phno );
				RequestDispatcher rd = request.getRequestDispatcher("main");
				rd.forward(request, response);
			}else {
				RequestDispatcher rd = request.getRequestDispatcher("Userlogin.html");
				pr.print("<script>" +
        	            "window.onload = function() {" +
        	            "  document.getElementById('error-details').innerHTML = 'Email / Password is Wrong';" +
        	            "};" +
        	            "</script>");
				rd.include(request, response);

			}
			
			
		} catch (Exception e) {
			e.printStackTrace();
		}
		
	}

}
