<%@page import="com.KeSaGo.Files.Restaurant"%>
<%@page import="java.util.*"%>
<%@page import="com.KeSaGo.Files.User"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%
User u = (User) request.getAttribute("user");
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>KeSaGo | Home</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH"
	crossorigin="anonymous">
	<link rel="shortcut icon" href="./images/logo.png" type="image/png">
<link
	href="https://fonts.googleapis.com/css2?family=Dancing+Script:wght@600&display=swap"
	rel="stylesheet">
<script src="https://kit.fontawesome.com/33bbd11d25.js"
	crossorigin="anonymous"></script>
</head>
<body>

	<!-- Maim Content Start -->
	<center style="margin-top: 20px;">
		<img id="logo" src="./images/logo.png" draggable="false" alt="logo">
		<div class="btn">
			<button id="Cart"
				style="margin-top: -50px; margin-left: 100px; background-color: transparent; color: white; outline: none; border: none; font-size: 29px;">
				<i class="fa fa-cart-shopping"></i>
			</button>
			<button id="menu" class="btn btn-primary" type="button"
				data-bs-toggle="offcanvas" data-bs-target="#offcanvasRight"
				aria-controls="offcanvasRight">
				<i class="fa fa-bars"></i>
			</button>
		</div>

		<div class="search">
			<input type="text" name="search" id="search"
				placeholder="Search for food" style="text-align: center;">
		</div>
	</center>

	<h2
		style="display: flex; justify-content: start; font-family: 'Dancing Script', cursive; align-items: center; margin-top: 100px; margin-left: 50px;">
		popular restaurants for you !</h2>



	<%
	List<Restaurant> restList = (List) request.getAttribute("restlist");
	%>


	<!-- Restaurant Cards -->
	<div class="cards">
		<% for (Restaurant r : restList) { %>

<form action="openRestaurant" method="post" style="cursor:pointer;">
    <input type="hidden" name="id" value="<%= r.getId() %>">

    <div class="card"
         onclick="this.closest('form').submit();"
         style="width:400px; background-color:black; border:0;">

        <img src="viewPoster?id=<%=r.getId()%>" class="card-img-top" alt="Logo">

        <div class="card-body" style="background-color:white;">
            <center><h3 style="font-weight:bold;"><%=r.getName()%></h3></center>

            <div style="display:flex; justify-content:space-between; margin-top:30px;">
                <div>
                    <i class="fa fa-location-dot"></i>
                    <span style="font-weight:bold; margin-left:5px;"><%=r.getAddress()%></span>
                </div>
                <div>
                    <i class="fa fa-cutlery"></i>
                    <span style="font-weight:bold; margin-left:5px;"><%=r.getType()%></span>
                </div>
                <div>
                    <i class="fa-solid fa-motorcycle"></i>
                    <span style="font-weight:bold; margin-left:5px;">Free</span>
                </div>
            </div>

            <p style="margin-top:30px;"><%=r.getDesc()%></p>
            <!--<div>
            <% String status = r.getStatus(); 
            	boolean online = ("Online".equalsIgnoreCase(status));
            	if(online){
            %>
            	<button disabled="disabled"style="background-color: rgb(84, 206, 84);
        height: 35px;
        border: none;
        font-weight: bold;
        border-radius: 5px;
        width: 100px;
        color: black;
        "
        >Available</button>
            <%}else{ %>
            	<button disabled="disabled"style="background-color: rgb(247, 33, 33);
        height: 35px;
        border: none;
        font-weight: bold;
        border-radius: 5px;
        width: 150px;
        color: black;
        "
        >Not Available</button>

            <%} %>
            </div>-->
        </div>
    </div>
</form>

<% } %>
		
</div>
<!-- Restauarnt Cards End -->




	<!-- main Content End -->
	<div style="background-color: rgb(0, 0, 0); color: white;"
		class="offcanvas offcanvas-end" tabindex="-1" id="offcanvasRight"
		aria-labelledby="offcanvasRightLabel">
		<div class="offcanvas-header">
			<h3 class="offcanvas-title" id="offcanvasRightLabel"
				style="margin-top: 20px; font-family: 'Dancing Script', cursive;">
				Welcome
				<%=u.getName()%>
				!
			</h3>
			<button type="button" class="btn-close" data-bs-dismiss="offcanvas"
				aria-label="Close"></button>
			<br>
		</div>
		<div class="x"
			style="display: flex; justify-content: center; align-items: center; color: white; margin-top: 100px;">

			<!-- Menu Content -->
			<img id="menu-profile-pic" src="getImage?phno=<%=u.getPhno()%>"
				alt="" height="180px" width="210px" style="border-radius: 0px;">

		</div>
		<div class="list" style="margin-top: 80px;">

			<center>

				<form action="viewUser" method="get">
					<input type="hidden" name="phno" value="<%=u.getPhno()%>">
					<button id="cart-menu" type="submit">
						<i class="fa fa-user"></i> My Profile
					</button>
				</form>



				<form action="favourites" method="get">
					<input type="hidden" name="phno" value="<%=u.getPhno()%>">
					<button id="cart-menu" type="submit">
						<i class="fa-solid fa-bookmark"></i> My Favourites
					</button>
				</form>

				<form action="orderHistory" method="get">
					<input type="hidden" name="phno" value="<%=u.getPhno()%>">
					<button id="cart-menu" type="submit">
						<i class="fa fa-box"></i> My Orders
					</button>
				</form>


				<form action="aboutus" method="get">
					<input type="hidden" name="phno" value="<%=u.getPhno()%>">
					<button id="cart-menu" type="submit">

						<i class="fa-solid fa-address-card"></i> About Us
					</button>
				</form>

				<form action="help&support" method="get">
					<input type="hidden" name="phno" value="<%=u.getPhno()%>">
					<button id="cart-menu" type="submit">
						<i class="fa fa-headset"></i> Help and Support
					</button>
				</form>



				<button id="cart-menu"
					onclick="window.location.href='Userlogin.html'">
					<i class="fa-solid fa-right-from-bracket"></i> Log Out
				</button>

			</center>

		</div>
	</div>


	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI"
		crossorigin="anonymous"></script>
</body>
<style>
.x {
	display: flex;
	justify-content: end;
	align-items: center;
}

.list button {
	width: 100%;
	height: 40px;
	margin-top: 0.1px;
	border: 1px solid black;
}

body {
	background-color: black;
	color: white;
	text-transform: capitalize;
}

.offcanvas {
	border: none !important;
	outline: none !important;
	box-shadow: none !important;
}

.offcanvas-header {
	border-bottom: none !important;
}

.btn:focus, button:focus, #menu:focus, #menu:active {
	outline: none !important;
	box-shadow: none !important;
	border: none !important;
}

#logo {
	height: 120px;
	width: auto;
}

#menu-profile-pic {
	height: auto;
	width: 200px;
}

.btn {
	display: flex;
	justify-content: end;
	margin-top: -45px;
	align-items: center;
	margin-left: 30px;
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

.list button {
	width: 400px;
	margin-top: 3px;
	margin-bottom: 3px;
	border: none;
	background-color: rgb(50, 52, 66);
	color: white;
}

.cards {
	display: flex;
	flex-wrap: wrap;
	justify-content: center;
	gap: 25px;
	padding: 20px;
}

.card {
	margin-top: 150px;
	margin-left: 50px;
	width: 400px;
	border-radius: 15px;
	overflow: hidden;
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
	background: #fff;
	display: flex;
	flex-direction: column;
	transition: all 0.3s ease;
}

.card img {
	width: 100%;
	height: 250px;
	display: block;
	border: none;
	border-radius: 0;
	margin: 0;
}

.card:hover {
	transform: translateY(-8px);
	box-shadow: 0 10px 25px rgba(0, 0, 0, 0.15);
}

.card-body {
	padding: 18px;
	text-align: center;
}

.card-text {
	color: #333;
	font-size: 1rem;
	line-height: 1.5;
}

.action {
	display: flex;
	justify-content: space-between;
	align-items: center;
	padding: 15px 18px;
	border-top: 1px solid #eee;
}

input[type="submit"] {
	width:160px;
	flex: 1;
	margin: 0 5px;
	padding: 10px 15px;
	border: none;
	border-radius: 8px;
	background: linear-gradient(135deg, #007bff, #007bff);
	color: white;
	font-weight: 600;
	cursor: pointer;
	transition: all 0.3s ease;
}

#z{
	background: linear-gradient(135deg, #ff0015, #ff0026);
}

.action button:hover {
	transform: scale(1.05);
	box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2);
}

#menu-profile-pic {
	
}
</style>
<script>
const input = document.getElementById("search");
const placeholders = ["Restaurants" , "Near by you" , "Veg" , "Non Veg"];
let i = 0;

setInterval(() => {
  input.placeholder ="Search for "+ "\""+placeholders[i]+"\"";
  i++;
  if(i>=placeholders.length){
    i=0;
  }
}, 1500);


const searchInput = document.getElementById("search");

searchInput.addEventListener("keyup", function () {
    let filter = searchInput.value.toLowerCase();
    let cards = document.querySelectorAll(".card");

    cards.forEach(card => {
        let title = card.querySelector("h3").textContent.toLowerCase();
        let address = card.querySelector(".x span").textContent.toLowerCase();
        let type = card.querySelector(".y span").textContent.toLowerCase();

        if (title.includes(filter) || address.includes(filter) || type.includes(filter)) {
            card.style.display = "block";
        } else {
            card.style.display = "none";
        }
    });
});





</script>

</html>