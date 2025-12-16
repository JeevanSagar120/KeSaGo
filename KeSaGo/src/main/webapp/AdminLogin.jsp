<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>KeSaGo | Admin Login</title>
    <link rel="shortcut icon" href="./images/logo.png" type="image/png">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://kit.fontawesome.com/33bbd11d25.js" crossorigin="anonymous"></script>
</head>
<style>
    body { background-color: black; color: white; }
    #loginContent { width: 360px; margin: 100px auto;  border-radius:5px; background-color: white; padding: 30px; color: black; }
    .form-text { color: red; font-size: 16px; animation: blink 0.9s alternate-reverse infinite; }
    #btn { width: 100px; font-size: 17px; background-color: red; border: none; color: white; }
</style>
<body>

    <div class="text-center mt-4">
        <img src="./images/logo.png" alt="Logo" style="height: 120px; width: 400px;">
    </div>

    <div id="loginContent">
        <form action="adminlogin" method="post">
            <center><h3>Admin Login</h3></center>

            <div class="mb-3">
                <label for="email" class="form-label">Email address</label>
                <input type="email" name="email" class="form-control" id="email" placeholder="mail@xyz.com" required>
            </div>

            <div class="mb-3">
                <label for="password" class="form-label">Password</label>
                <input type="password" name="password" class="form-control" id="password" placeholder=". . . . . . ." required>
            </div>

            
            <div class="mb-3 form-check">
                <input type="checkbox" class="form-check-input" id="chkbtn">
                <label class="form-check-label" for="chkbtn">Show Password</label>
            </div>

            
            <div class="form-text mb-3 text-center">
                <strong>${error}</strong>
            </div>

            <div class="text-center">
                <button id="btn" class="btn" type="submit"><i class="fa fa-user"></i> Login</button>
            </div>
        </form>
    </div>

    <div class="credits text-center mt-5">
        <p style="color: white; font-size: 20px;">&copy; 2025 KeSaGo, All Rights Reserved.</p>
    </div>

    
    <script>
        const userpassword = document.getElementById('password');
        const chkbtn = document.getElementById('chkbtn');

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
