<%@page import="com.KeSaGo.Files.Restaurant"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<%
Restaurant r = (Restaurant) request.getAttribute("restaurant");
%>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>KeSaGo | <%=r.getName()%></title>
<link rel="shortcut icon" href="./images/logo.png" type="image/png">
<script src="https://kit.fontawesome.com/33bbd11d25.js"
	crossorigin="anonymous"></script>
</head>
<body>

	<div class="status">
		Current Status :
		<%
	if (r.getStatus().equalsIgnoreCase("Online")) {
	%>
		<h3 style="color: green;margin-right: 80px;">Online</h3>
		<%
		} else {
		%>
		<h3 style="color: tomato; margin-right: 80px;">Offline</h3>
		<%
		}
		%>

		<form action="UpdateRestaurantstatus" method="post">
			<input type="hidden" name="id" value="<%=r.getId()%>"> <select
				name="status" id="status">
				<option value="Offline">Offline</option>
				<option value="Online">Online</option>
			</select>
			<button style="height: 50px; width: 100px;" type="submit">Update</button>
		</form>
	</div>

	<center>
		<div class="img">
			<img src="./images/logo.png" alt="AppLogo">
		</div>
	</center>

	<h1 style="margin-top: 100px;">
		Welcome Back <span style="color: tomato;"><%=r.getName()%></span> !
	</h1>

	<div class="services">
		<!-- restaurent ID -->
		<form action="myFoodItems" method="post">
			<input type="hidden" name="id" value="<%=r.getId()%>">
			<button type="submit">My Food Items</button>

		</form>

		<form action="addFoodItem" method="post">
			<input type="hidden" name="id" value="<%=r.getId()%>">
			<button type="submit">
				+ <br> Add Item
			</button>
		</form>

		<form action="viewRestaurant?phno=<%=r.getPhno()%>" method="post">
			<button type="submit">My Profile</button>
		</form>

		<form action="helpAndSupport.jsp" method="post">
			<button type="submit">
				Help and Support <i class="fa fa-headset"></i>
			</button>
		</form>

	</div>
</body>
</html>
<style>
body {
	background-color: black;
	color: white;
	text-transform: capitalize;
}

.img img {
	margin-top: -70px;
	height: 100px;
	width: 180px;
}

button {
	height: 70px;
	width: 250px;
	font-size: 20px;
	font-weight: bold;
	background-color: rgb(255, 255, 255);
	margin: 20px 20px 20px 20px;
	border: 0px;
	border-radius: 10px;
	cursor: pointer;
}

.services {
	display: flex;
	justify-content: center;
	align-items: center;
	flex-wrap: wrap;
	margin-top: 130px;
}

select {
	height: 50px;
	width: 90px;
	outline: none;
	background-color: white;
	border-radius: 10px;
	font-weight: bold;
	margin-top: 20px;
}

option {
	font-weight: bold;
}

.status {
	display: flex;
	justify-content: end;
	align-items: center;
	margin-top: 30px;
}
</style>