package com.KeSaGo.Files;

import java.io.IOException;
import java.io.OutputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/viewPoster")
public class viewPoster extends HttpServlet {
		public void service(HttpServletRequest request , HttpServletResponse response) throws IOException {
			int id = Integer.parseInt(request.getParameter("id"));
			String query = " select image from Restaurants where id = ?";
			try {
				Class.forName(DBUtil.className);
				Connection connection = DriverManager.getConnection(DBUtil.url, DBUtil.name,DBUtil.pass);
				PreparedStatement psmt = connection.prepareStatement(query);
				psmt.setInt(1, id);
				ResultSet rs = psmt.executeQuery();
				if(rs.next()) {
					byte[] imgData = rs.getBytes(1);
	                if (imgData != null) {
	                    response.setContentType("image/*");
	                    OutputStream out = response.getOutputStream();
	                    out.write(imgData);
	                    out.close();
	                }
				}
			} catch (ClassNotFoundException | SQLException e) {
				e.printStackTrace();
			}
		}
}
