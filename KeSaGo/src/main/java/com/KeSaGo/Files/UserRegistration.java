package com.KeSaGo.Files;

import java.io.IOException;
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


@WebServlet("/register")
public class UserRegistration extends HttpServlet{
	
	public void service(HttpServletRequest request , HttpServletResponse response) throws IOException {
		
//				name , mail , password ,
				String name = request.getParameter("name");
				String  mail = request.getParameter("mail");
				String pass = request.getParameter("password");
				String dob = request.getParameter("dob");
				String phno = request.getParameter("phno");
				String chkQuery = "Select * from users where phno = ?";
				String query = "insert into users (name, phno , dob , email , password) values (?,?,?,?,?)";
				String url = DBUtil.url;
				String usrname = DBUtil.name;
				String password = DBUtil.pass;
				PrintWriter pr = response.getWriter();
				try {
					Class.forName("com.mysql.cj.jdbc.Driver");
					Connection connection = DriverManager.getConnection(url,usrname,password);
					PreparedStatement psmtch = connection.prepareStatement(chkQuery);
					psmtch.setString(1, phno);
					ResultSet rs = psmtch.executeQuery();
					if(rs.next()) {
			        	   response.setContentType("text/html;charset=UTF-8");
			        	   pr.print("<script>" +
			        	            "window.onload = function() {" +
			        	            "  document.getElementById('error-details').innerHTML = 'Account already exists';" +
			        	            "};" +
			        	            "</script>");
			        	   RequestDispatcher rd = request.getRequestDispatcher("UserRegistration.html");
			        	   rd.include(request, response);

			           }else {
			        	   	PreparedStatement psmt = connection.prepareStatement(query);
							psmt.setString(1, name);
							psmt.setString(2, phno);
							psmt.setString(3, dob);
							psmt.setString(4, mail);
							psmt.setString(5, pass);
							
							if(phno.length()>10) {
								response.setContentType("text/html;charset=UTF-8");
					        	   pr.print("<script>" +
					        	            "window.onload = function() {" +
					        	            "  document.getElementById('error-details').innerHTML = 'Mobile Number should be 10 digits';" +
					        	            "};" +
					        	            "</script>");
					        	   RequestDispatcher rd = request.getRequestDispatcher("UserRegistration.html");
					        	   rd.include(request, response);

							}else {
								int  rowCount = psmt.executeUpdate();
								if(rowCount>0) {
									request.setAttribute("phno", phno);
									RequestDispatcher rd = request.getRequestDispatcher("details.jsp");
						        	   rd.forward(request, response);
						        	   
								}

							}
														
			           }

					} catch (Exception e) {
					e.printStackTrace();
				}
		
	}

}
