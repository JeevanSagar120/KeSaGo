<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>KeSaGo | Restaurant Registration </title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
    <script src="https://kit.fontawesome.com/33bbd11d25.js" crossorigin="anonymous"></script>
    <link rel="shortcut icon" href="./images/logo.png" type="image/png">
</head>
<style>
	body{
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
    height: 1000px;
    width: 500px;
    border: 1px solid black;
    border-radius:5px;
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
i{
    font-size: 14px;
}
.btnsection{
    display: flex;
    justify-content: center;
    align-items: center;
}

span{
    float: right;
    display: flex;
    justify-content: end;
}

.lgntype{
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

    <!-- Login Form -->
    <div class="container-fluid" id="loginContent">
        <form action="RestaurantRegister" method="post" enctype="multipart/form-data">
            <center><h3 style="margin-bottom: 30px;"> Restaurant Registration</h3></center>
            <div class="mb-3">
                <label for="name" class="form-label"><i><b>Restaurant Name</b></i></label>
                <input type="text" name="name" class="form-control" id="name" placeholder="Restaurant Name" required>
            </div>
            <div class="mb-3">
                <label for="phno" class="form-label"><i><b>Phone Number</b></i></label>
                <input type="text" name="phno" class="form-control" id="phno" placeholder="Restaurant Phno" required>
            </div>
            <div class="mb-3">
                <label for="email" class="form-label"><i><b>email</b></i></label>
                <input type="text" name="email" class="form-control" id="email" placeholder="Email" required>
            </div>
            <div class="mb-3">
                <label for="address" class="form-label"><i><b>Restaurant Address</b></i></label>
                <input type="text" name="address" class="form-control" id="address" placeholder="Restaurant Address" required>
            </div>
            <div class="mb-3">
                <label for="address" class="form-label"><i><b>Restaurant Type (Veg / Non Veg)</b></i></label>
                <input type="text" name="type" class="form-control" id="type" placeholder="Restaurant Type" required>
            </div>
            <div class="mb-3">
                <label for="address" class="form-label"><i><b>Restaurant Description</b></i></label>
                <input type="text" name="desc" class="form-control" id="desc" placeholder="Restaurant Description" required>
            </div>
            <div class="mb-3">  
                <label for="img" class="form-label"><i><b>profile Pic</b></i></label>
                <input type="file" accept=".jpg, .jpeg" name="img" class="form-control" id="img" required>
            </div>
            <div class="mb-3">
                <label for="password" class="form-label"><i><b>Set Password</b></i></label>
                <input type="password" name="password" class="form-control" id="password" placeholder=". . . . . . . . . ." required>
            </div>

            <div class="mb-3 form-check">
                <input type="checkbox" class="form-check-input" id="chkbtn" style="accent-color: red;">
                <label class="form-check-label" for="chkbtn">Show Password</label>
            </div>

            <div class="form-text mb-3">
                <center><strong id="error-details">${error}</strong></center>
            </div>

            <center>
                <div class="btnsection">
                    <button id="btn" class="btn" type="submit"><i class="fa fa-user"></i>Register</button>
                </div>
            </center>

            <hr>

            <center>
                            <p style="text-decoration: underline;">
                                    Already a Partner ? Login 
            </p>
                <a class="btn btn-primary" href="RestaurantLogin.jsp">Login</a>
            </center>
        </form>
    </div>

    <!-- Footer -->
    <div class="credits">
        <p style="color: white; font-size: 20px; margin-top: 170px;">
            &copy; 2025 KeSaGo , All Rights Reserved.
        </p>
    </div>

`   <!-- User Deatils form Ends -->


    <script>
    var userpassword = document.getElementById('password');
    var chkbtn = document.getElementById('chkbtn');
    var errorDetails = document.getElementById('error-details');

    // Password Visibility Toggle
    chkbtn.addEventListener('change', function () {
        if (userpassword.type === "password") {
            userpassword.type = "text";
        } else {
            userpassword.type = "password";
        }
    });
    </script>
</body>
</html>