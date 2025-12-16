<%@page import="java.util.List"%>
<%@page import="com.KeSaGo.Files.Restaurant"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta http-equiv="refresh" content="1">
<title>KeSaGo | Restaurants</title>
<link rel="shortcut icon" href="./images/logo.png" type="image/png">
</head>
<body>

<style>

	body {
	background-color: black;
	color: white;
}

table {
	background-color: rgb(243, 239, 242);
	color: black;
	border: none;
	border-radius: 10px;
	margin-top: 0px;
	margin-bottom: 200px;
	font-size: 20px;
}

img {
	margin-top: 50px;
	height: 120px;
	width: 300px;
}

a{
	height:30px;
	width:150px;
	font-size:20px;
	color:black;
	border-radius: 5px;
	align-content: center;
	margin-left: 20px;
	margin-right: 10px;
	margin-top: 15px;
	margin-bottom: 15px;
}
</style>
	<center>
		<img src="./images/logo.png" alt="Logo">
	</center>
	
	<center style="margin-top: 40px;">
    <input type="text" id="searchInput" placeholder="Search by Name , Phone..."
           style="padding: 10px; width: 500px; border-radius: 10px; border: none; height: 40px; margin-top:100px;" 
           onkeyup="searchTable()" />
</center>
	<%List<Restaurant> restaurantList= (List<Restaurant>)  request.getAttribute("restaurantList"); %>
	<div style="font-size:10px; display: flex;justify-content: end; align-items: center; margin-right: 130px;margin-top: 50px">
		<h1>
			Total Users : <%=restaurantList.size() %>
		</h1>
	</div>
<table border="0" cellspacing="0" cellpadding="15" align="center">
			<tr>
				<td colspan="5" align="center">
					<h2>Restaurant Dashboard</h2>
				</td>
				
			</tr>
			<tr>
				<th>SlNo</th>
				<th>Name</th>
				<th>Mobile Number</th>
				<th>Status</th>
				<th>Actions</th>
			</tr>
	<%
		
		if(restaurantList!=null && restaurantList.size()!=0){
			int x=1;
			for(Restaurant u : restaurantList){
				
	%>
		<tr>
				<td><center><%=x++%></center></td>
				<td><center><%=u.getName()%></center></td>
				<td><center><%=u.getPhno()%></center></td>
				<td><center>
					<% if(u.getStatus().equalsIgnoreCase("online")){ %>
					<a
							style="text-decoration: none; background-color: green; display: inline-block; text-align: center; color: black; padding: 5px 10px;">
							<%=u.getStatus() %>
						</a>
					<%}else{ %>
						<a
							style="text-decoration: none; background-color: red; display: inline-block; text-align: center; color: black; padding: 5px 10px;">
							<%=u.getStatus() %>
						
					<%} %>
				</center></td>
				<td>
						<a href="viewRestaurant?phno=<%=u.getPhno()%>"
							style="text-decoration: none; background-color: mediumaquamarine; display: inline-block; text-align: center; color: black; padding: 5px 10px;">
							View Profile
						</a>
					
						<a href="editRestaurant?phno=<%=u.getPhno()%>"
							style="text-decoration: none; background-color: cadetblue; display: inline-block; text-align: center; color: black; padding: 5px 10px;">
							Edit Restaurant
						</a>
					
						<a href="deleteRestaurant?phno=<%=u.getPhno()%>"
							style="text-decoration: none;  background-color: tomato; display: inline-block; text-align: center; color: black; padding: 5px 10px;">
							Delete Restaurant
						</a>
					
				</td>

				
			</tr>
			
		
	<% 	
			}
		}else{
	%>		
			<tr>
				<td colspan="5" style="color: red;"><center>No Restaurants found</center></td>
			</tr>
	<%
		}
	%>
	</table>
	</div>
</body>
<script>
function searchTable() {
    let input = document.getElementById("searchInput").value.toLowerCase();
    let table = document.querySelector("table");
    let rows = table.getElementsByTagName("tr");

    for (let i = 1; i < rows.length; i++) { // skip header row
        let cells = rows[i].getElementsByTagName("td");
        let match = false;

        for (let j = 0; j < cells.length; j++) {
            if (cells[j]) {
                let text = cells[j].innerText.toLowerCase();
                if (text.includes(input)) {
                    match = true;
                    break;
                }
            }
        }

        rows[i].style.display = match ? "" : "none";
    }
}
</script>

</html>