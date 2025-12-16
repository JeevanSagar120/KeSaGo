<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>KeSaGo | User Reistration</title>
<link rel="shortcut icon" href="./images/logo.png" type="image/png">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH"
	crossorigin="anonymous">
<script src="https://kit.fontawesome.com/33bbd11d25.js"
	crossorigin="anonymous"></script>
</head>
<style>
body {
	background-color: black;
	color: white;
}

label {
	font-size: 17px;
	font-weight: bold;
	margin-bottom: px;
	text-transform: capitalize;
}

h3 {
	text-decoration: underline;
	text-transform: capitalize;
}

#chkbtn {
	color: black;
	border: 1px solid black;
	accent-color: red;
}

.imgdetails {
	display: flex;
	justify-content: center;
	align-items: center;
	margin-top: 50px;
}

img {
	height: 120px;
	width: 400px;
}

#loginContent {
	display: flex;
	justify-content: center;
	align-items: center;
	height: 300px;
	width: 360px;
	border: 1px solid black;
	border-radius: 5px;
	background-color: white;
	margin-top: 100px;
	color: black;
	filter: blur(0px);
}

#btn {
	width: 100px;
	font-size: 17px;
	background-color: rgb(255, 0, 0);
	border: none;
	color: white;
}

.form-text {
	color: red;
	font-size: 16px;
	animation: blink 0.9s alternate-reverse infinite;
}

.credits {
	display: flex;
	justify-content: center;
	align-items: center;
}

i {
	font-size: 14px;
}

.btnsection {
	display: flex;
	justify-content: center;
	align-items: center;
}

span {
	float: right;
	display: flex;
	justify-content: end;
}

.lgntype {
	display: flex;
	justify-content: end;
	align-items: center;
}
</style>
<body style="background-color: black;">


	<!-- User Details form Start  -->
	<div class="imgdetails">
		<img src="./images/logo.png" alt="Logo">
	</div>

	<center style="margin-top: 150px">
		<h1>Add Few More Details</h1>
	</center>
	<!-- Login Form -->
	<div class="container-fluid" id="loginContent">
		<form action="food" method="post" enctype="multipart/form-data">
			<input type="hidden" name="phno" id="phno" value="${phno}">
			<div class="mb-3">
				<label for="img" class="form-label"><i><b>profile
							Pic</b></i></label> <input type="file" accept=".jpg, .jpeg" name="img"
					class="form-control" id="img" required>
			</div>

			<div class="mb-3">
				<label for="address" class="form-label"><i><b>Address</b></i></label>
				<input type="address" name="address" class="form-control"
					id="address" placeholder="Your Address" required>
			</div>


			<div class="form-text mb-3">
				<center>
					<strong id="error-details"></strong>
				</center>
			</div>

			<center>
				<div class="btnsection">
					<button id="btn" style="margin-top: 15px;" class="btn"
						type="submit">
						</i> Continue
					</button>
				</div>
			</center>
		</form>
	</div>

	<!-- Footer -->
	<div class="credits">
		<p style="color: white; font-size: 20px; margin-top: 170px;">
			&copy; 2025 KeSaGo , All Rights Reserved.</p>
	</div>

</body>
</html>