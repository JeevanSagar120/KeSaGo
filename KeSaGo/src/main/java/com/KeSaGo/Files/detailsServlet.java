package com.KeSaGo.Files;

import java.io.InputStream;
import java.sql.Blob;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.RequestDispatcher;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

@WebServlet("/food")
@MultipartConfig(maxFileSize = 16177215)
public class detailsServlet extends HttpServlet{
		public void service (HttpServletRequest request , HttpServletResponse response) {
			
			String query = "update users set image = ? , address = ? where phno = ?";
				try {
					Class.forName(DBUtil.className);
					Connection connection = DriverManager.getConnection(DBUtil.url,DBUtil.name,DBUtil.pass);
					
					Part  img = request.getPart("img");
					InputStream inpstream = img.getInputStream();
					
					String addrs = request.getParameter("address");
					
					String phno = request.getParameter("phno");
					
					PreparedStatement psmt = connection.prepareStatement(query);
					psmt.setBlob(1, inpstream);
					psmt.setString(2, addrs);
					psmt.setString(3, phno);
					int x = psmt.executeUpdate();
					if(x>0) {
						request.setAttribute("phno", phno);
						request.getRequestDispatcher("main").forward(request, response);

					}else {
						request.getRequestDispatcher("details.html").include(request, response);
					}
				} catch (Exception e) {
					e.printStackTrace();
				}
		}
}
