package com.KeSaGo.Files;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/restaurants")
public class restaurants extends HttpServlet{
	public void service(HttpServletRequest request , HttpServletResponse response) throws ServletException, IOException {
		List<Restaurant> restaurantList = DBUtil.getRestaurantList();
		request.setAttribute("restaurantList", restaurantList);
		request.getRequestDispatcher("restaurants.jsp").forward(request, response);
	}
}
