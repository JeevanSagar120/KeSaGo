<%@page import="java.util.List"%>
<%@page import="com.KeSaGo.Files.admin"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>KeSaGo | Admins</title>
<link rel="shortcut icon" href="./images/logo.png" type="image/png"></head>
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
	margin-top: 100px;
}

img {
	margin-top: 50px;
	height: 120px;
	width: 300px;
}
a{
	height:30px;
	width:140px;
	font-size:20px;
	color:black;
	border-radius: 15px;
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
<table border="1" cellspacing="0" cellpadding="15" align="center">
			<tr>
				<td colspan="5" align="center">
					<h2>Admin Dashboard</h2>
				</td>
			</tr>
			<tr>
				<th>Id</th>
				<th>Email</th>
				<th>Password</th>
				<th>Registered Date and Time</th>
				<th>Actions</th>
			</tr>
	<%
		List<admin> adminList = (List<admin>)  request.getAttribute("adminList");
		if(adminList!=null && adminList.size()!=0){
			for(admin u : adminList){
				
	%>
		<tr>
				<td><center><%=u.getId()%></center></td>
				<td><center><%=u.getName()%></center></td>
				
				
				<td><center><%=u.getPassword()%></center></td>
				<td><center><%=u.getDateReistered()%></center></td>
				<td>
						<a href="viewUser?phno=<%=u.getName()%>"
							style="text-decoration: none; background-color: mediumaquamarine; display: inline-block; text-align: center; color: black; padding: 5px 10px;">
							View Admin
						</a>
					
						<a href="editUser?phno=<%=u.getName()%>"
							style="text-decoration: none; background-color: cadetblue; display: inline-block; text-align: center; color: black; padding: 5px 10px;">
							Edit Admin	
						</a>
					
						<a href="deleteUser?phno=<%=u.getName()%>"
							style="text-decoration: none;  background-color: tomato; display: inline-block; text-align: center; color: black; padding: 5px 10px;">
							Delete Admin
						</a>
					
				</td>
				
			</tr>
		
	<% 	
			}
		}else{
	%>		
			<tr>
				<td colspan="5" style="color: red;"><center>No admins found</center></td>
			</tr>
	<%
		}
	%>
	</table>
	</div>
</body>
</html>