<%@page import="com.KeSaGo.Files.Food"%>
<%@page import="com.KeSaGo.Files.Restaurant"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%
Restaurant r = (Restaurant) request.getAttribute("restaurant");
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta http-equiv="refresh"
	content="6;URL=openRestaurant?id=<%=r.getId()%>">

<meta name="viewport" content="width=device-width, initial-scale=1.0">
<link rel="shortcut icon" href="./images/logo.png" type="image/png">
<title>KeSaGo | <%=r.getName()%></title>
<link
	href="https://fonts.googleapis.com/css2?family=Dancing+Script:wght@600&display=swap"
	rel="stylesheet">
<script src="https://kit.fontawesome.com/33bbd11d25.js"
	crossorigin="anonymous"></script>
</head>
<body>


	<!-- Restaurant Details -->

	<center>
		<div class="restaurant-details">
			<div class="img">
				<img id="logo" src="viewPoster?id=<%=r.getId()%>"
					alt="RestaurantLogo">
			</div>
			<div>
				<h1 style="font-size: 50px; color: tomato;">
					<%=r.getName()%>
					</h3>
			</div>
			<div class="detals">
				<p>
					<strong>Restuarant ID : </strong>
					<%=r.getId()%>
				</p>

				<p>
					<strong><%=r.getEmail()%></strong>
				</p>
				<p>
					<i class="fa fa-location-dot"></i> <strong><%=r.getAddress()%></strong>
				</p>
				<p>
					<i class="fa-basic fa-cutlery"></i> <strong> <%=r.getType()%></strong>
				</p>


				<%
				if (r.getStatus().equalsIgnoreCase("Online")) {
				%>
				<i class="fa-brands fa-font-awesome"></i> <strong
					style="color: green;"> <%=r.getStatus()%></strong>
				<%
				} else {
				%>
				<i class="fa-brands fa-font-awesome"></i> <strong
					style="color: red;"> <%=r.getStatus()%></strong>
				<%
				}
				%>


			</div>
		</div>
	</center>

	<center>
		<div class="search">
			<input type="text" name="search" id="search"
				placeholder="Search Items in <%=r.getName()%>"
				style="text-align: center;">
		</div>

	</center>


	<center style="margin-top: 100px;">
		<h3>Our Dishes</h3>
	</center>
	<!-- Restaurant Detilas End -->

	<!-- Main Content -->
	<div class="main">
	<% Food f = (Food) request.getAttribute("food");
		
	%>
			<% if(f!=null) {%>
			<h1><%= f.getName() %></h1>
			<h2><%= f.getPrice() %></h2>
			<%}else{ %>
			<center><h1 style="color: red; margin-top: 150px">Currently Not Delivering</h1></center>
			<style>
			#logo{
			filter: grayscale();
			}
</style>
			<%} %>	
	</div>
	<!-- Main Content Ends -->
</body>
</html>
<style>
* {
	transition: none !important;
	animation: none !important;
}

body {
	background-color: black;
	color: white;
	/* font-family: 'Great Vibes', cursive; */
}

#logo {
	height: 120px;
	widows: 100px;
	border-radius: 10px;
}

.restaurant-details {
	display: flex;
	justify-content: space-around;
	align-items: center;
}

h3 {
	font-family: 'Great Vibes', cursive;
}

#search {
	font-family: 'Great Vibes', cursive;
	margin-top: 100px;
	width: 300px;
	height: 50px;
	border: none;
	outline: none;
	position: sticky;
	border-radius: 10px;
	text-transform: capitalize;
	font-weight: bold;
}
</style>