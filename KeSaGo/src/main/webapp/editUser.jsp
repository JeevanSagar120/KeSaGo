<%@page import="com.KeSaGo.Files.User"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<%
	List<User> list =(List<User>) request.getAttribute("userList");
	for(User u : list) {
%>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>KeSaGo | Edit User <%= u.getName()%></title>
    <link rel="shortcut icon" href="./images/logo.png" type="image/png">
    <link rel="stylesheet" href="UserRegister.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
    <script src="https://kit.fontawesome.com/33bbd11d25.js" crossorigin="anonymous"></script>
</head>
<body style="background-color: black;">

    <!-- User Details form Start  -->
    <div class="imgdetails">
        <img src="./images/logo.png" alt="Logo">
    </div>
    <!-- Login Form -->
    <div class="container-fluid" id="loginContent" style=height:680px;>
        <form action="updateUser" method="post">
            <center><h3>Edit User </h3></center>
             <input type="hidden" name="id" value="<%= u.getId() %>">
            <div class="mb-3">
                <label for="name" class="form-label"><i><b>Name</b></i></label>
                <input type="text" name="name" class="form-control" id="name" value="<%= u.getName() %>" required>
            </div>
            <div class="mb-3">
                <label for="phno" class="form-label"><i><b>Phone no</b></i></label>
                <input type="text" name="phno" class="form-control" id="phno" value="<%= u.getPhno() %>" required>
            </div>
            <div class="mb-3">
                <label for="dob" class="form-label"><i><b>Date of Birth</b></i></label>
				<input type="date" name="dob" class="form-control" id="dob" value="<%= u.getDob() %>" required>
            </div>
            <div class="mb-3">
                <label for="email" class="form-label"><i><b>Email address</b></i></label>
                <input type="email" name="email" class="form-control" id="email" value="<%= u.getEmail() %>" required>
            </div>

            <div class="mb-3">
                <label for="password" class="form-label"><i><b>Password</b></i></label>
                <input type="password" name="password" class="form-control" id="password" value="<%= u.getPassword() %>" required>
            </div>

            <div class="mb-3 form-check">
                <input type="checkbox" class="form-check-input" id="chkbtn" style="accent-color: red;">
                <label class="form-check-label" for="chkbtn">Show Password</label>
            </div>
            <div class="mb-3">
                <label for="address" class="form-label"><i><b>Address</b></i></label>
                <input type="text" name="address" class="form-control" id="address" value="<%= u.getAddress()%>" required>
            </div>

            <div class="form-text mb-3">
                <center><strong id="error-details" style=color:red;></strong></center>
            </div>
            <center>
                <div class="btnsection">
                    <button id="btn" class="btn btn-primary" type="submit">Update</button>
                </div>
            </center>
        </form>
    </div>
 	<%
	}
 	%>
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