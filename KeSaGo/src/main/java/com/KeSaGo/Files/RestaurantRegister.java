package com.KeSaGo.Files;

import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

@WebServlet("/RestaurantRegister")
@MultipartConfig(maxFileSize = 16177215)
public class RestaurantRegister extends HttpServlet{
	public void service(HttpServletRequest request,HttpServletResponse response) throws IOException, ServletException {
		String name = request.getParameter("name");
		String phno = request.getParameter("phno");
		String email = request.getParameter("email");
		String address = request.getParameter("address");
		String password = request.getParameter("password");
		String desc = request.getParameter("desc");
		String type = request.getParameter("type");
		Part img = request.getPart("img");
		InputStream inpstream = img.getInputStream();
		String query = " insert into Restaurants (name,phno,email,password,address,image,r_desc,type) values (?,?,?,?,?,?,?,?)";
		String chkQuery = "select * from Restaurants where email=?";
		
		try {
			Class.forName(DBUtil.className);
			Connection connection = DriverManager.getConnection(DBUtil.url,DBUtil.name,DBUtil.pass);
			PreparedStatement stmt = connection.prepareStatement(chkQuery);
			stmt.setString(1, email);
			ResultSet rs = stmt.executeQuery();
			
			
			if(rs.next()) {
				String error = "Account Already Exists";
				request.setAttribute("error", error);
				RequestDispatcher rd = request.getRequestDispatcher("RestaurantRegister.jsp");
				rd.include(request, response);
			}else {
				PreparedStatement psmt = connection.prepareStatement(query);
				psmt.setString(1, name);
				psmt.setString(2, phno);
				psmt.setString(3, email);
				psmt.setString(4, password);
				psmt.setString(5, address);
				psmt.setBlob(6, inpstream);
				psmt.setString(7, desc);
				psmt.setString(8, type);
				if(phno.length()>10) {
					String error = "Invalid Mobile Number";
					request.setAttribute("error", error);
					request.getRequestDispatcher("RestaurantRegister.jsp").include(request, response);;
				}else {
					int x = psmt.executeUpdate();
					if(x>0) {
						RequestDispatcher r = request.getRequestDispatcher("text.html");
						r.forward(request, response);
					}
				}
			}
		} catch (Exception e) {
			
			e.printStackTrace();
		}
		
	}
}
