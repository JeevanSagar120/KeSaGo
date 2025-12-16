package com.KeSaGo.Files;

import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/admins")
public class admins extends HttpServlet {
	
	public  void service(HttpServletRequest request,HttpServletResponse response) {
		try {
			List<admin> adminList = DBUtil.getAdminList();
			request.setAttribute("adminList", adminList);
			RequestDispatcher rd = request.getRequestDispatcher("admins.jsp");
			rd.forward(request, response);
		} catch (Exception e) {
			e.printStackTrace();
		}
		
	}
}
