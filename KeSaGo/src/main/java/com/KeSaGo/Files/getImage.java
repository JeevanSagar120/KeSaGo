package com.KeSaGo.Files;

import java.awt.image.DataBuffer;
import java.io.OutputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/getImage")
public class getImage extends HttpServlet{
	public void service(HttpServletRequest request , HttpServletResponse response) {
		
		String phno = request.getParameter("phno");
		String query = "select image from users where phno = ?";
		
		try {
			Class.forName(DBUtil.className);
			Connection connection = DriverManager.getConnection(DBUtil.url,DBUtil.name,DBUtil.pass);
			PreparedStatement psmt = connection.prepareStatement(query);
			psmt.setString(1, phno);
			ResultSet rs = psmt.executeQuery();
			if(rs.next()) {
				byte[] imgData = rs.getBytes("image");
                if (imgData != null) {
                    response.setContentType("image/jpeg");
                    OutputStream out = response.getOutputStream();
                    out.write(imgData);
                    out.close();
                }
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
	}
}
