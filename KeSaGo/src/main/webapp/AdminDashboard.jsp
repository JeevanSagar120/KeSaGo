<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>KeSaGo | Admin Dashboard</title>
    <link rel="shortcut icon" href="./images/logo.png" type="image/png">
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600&family=Open+Sans:wght@400;600&display=swap" rel="stylesheet">
</head>
<body>
    <style>
        body{
            background-color: black;
        }
        img{
            height: 120px;
            width: 400px;
            margin-top: 80px;
            display: flex;
            justify-content: center;
            flex-wrap: wrap;
        }
        button{
            display: flex;
            justify-content: center;
            align-items: center;
            height: 60px;
            width: 250px;
            background-color: mediumaquamarine;
            color: rgb(0, 0, 0);
            font-weight: bold;
            font-size: 20px;
            border-radius: 10px;
            border: none;
            margin: 20px 20px 20px 20px;
            cursor: pointer;
            text-decoration: none;
            text-transform: capitalize;
        }
        .container{
            display: flex;
            justify-content: center;
            align-items: center;
            flex-wrap: wrap;
            margin-top: 100px;
        }
        /* h1, h2, h3 {
  font-family: 'Ga Maamli', 'Unbounded', sans-serif;

} */

body {
  font-family: 'Open Sans', ;  /* Readable body */
}

    </style>
    <center>
        <img src="./images/logo.png" alt="logo">
    </center>
    
    <center>
    	<h1 style="margin-top:100px;color: white;font-size: 50px;">
    		Admin Dashboard
    	</h1>
    </center>
    <div class="container">

        <div class="admins">
            <form action="admins">
                <button>
                    <h2>
                        Admins
                    </h2>
                </button>
            </form>
        </div>

        <div class="users">
            <form action="users">
                <button>
                    <h2>
                        users
                    </h2>
                </button>
            </form>
        </div>
        
        <div class="restaurants">
            <form action="restaurants">
                <button>
                    <h2>
                        restaurants
                    </h2>
                </button>
            </form>
        </div>

        <div class="raiders">
            <form action="raiders">
                <button>
                    <h2>
                        raiders
                    </h2>
                </button>
            </form>
        </div>

        <div class="userLogins">
            <form action="userActivity">
                <button>
                    <h2>
                        User Activity
                    </h2>
                </button>
            </form>
        </div>

    </div>
</body>
</html>