<%@page import="java.util.List"%>
<%@page import="com.KeSaGo.Files.User"%>
<%@ page import="javax.servlet.http.HttpServletResponse" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<link rel="shortcut icon" href="./images/logo.png" type="image/png">
</head>
<body>
	<div class="logo">
    <center>
        <img id="logo" src="./images/logo.png" alt="logo">
    </center>
</div>
    <%
    	List<User> viewList =(List<User>) request.getAttribute("viewlist");
    if(viewList!=null && viewList.size()!=0){
    	for(User u : viewList){
    %>
    	<div class="img-section">
            <center>
            
           <% if (u.getImg() != null) { %>
                <img src="getImage?phno=<%=u.getPhno()%>" alt="Profile Pic">
            <% } else { %>
                <h1><%= u.getName().charAt(0) %></h1>
                <h4 style="color:red;">Profile Picture Not Yet Uploaded!</h4>
            <% } %>
        </center>
    </center>
    </div>
    <title>KeSaGo | <%= u.getName() %></title>
    <div class="container">
        <table  border="1px solid black" cellpadding="10px" cellspacing="0px">
            <tr>
                <td>
                    Name : 
                </td>
                <td ><%=u.getName()%> </td>
            </tr>
            <tr>
                <td>
                    Date Of Birth :
                </td>
                <td><%= u.getDob() %></td>
            </tr>
            <tr>
                <td>
                    Email:
                </td>
                <td><%= u.getEmail() %></td>
            </tr>
            <tr>
            	<td>Password</td>
            	<td><%=u.getPassword()%></td>
            </tr>
            
            <tr>
                <td>
                    Phone No : 
                </td>
                <td><%= u.getPhno() %></td>
            </tr>
            <tr>
               <td>
                 Date Joined :
               </td>
               <td><%=u.getDateRegistered()%></td>
            </tr>
            <tr>
                <td>
                    address:
                </td>
                <td>
                <%=u.getAddress() %>
                </td>
            </tr>
        </table>
        
        <%
    	}
    }else{
        %>
        <center>
        	<h1 style="color: white; margin-top: 100px ; font-size: 40px">
    
        	<%
        	out.print(HttpServletResponse.SC_NOT_FOUND+ "     User Details Not Found");
        	%>
        </h1>
        </center>
        <%
    	}
        %>
    </div>
</body>
<style>
    body{
        background-color: black;
        
        color: white;
    }
    #logo{
        height: 120px;
        width: 300px;
        margin-top: 40px;
    }
    .img-section img{
        height: 300px;
        width: 400px;
        border-radius: 0%;
    }
    table{
        margin-top: 150px;
        align-items: center;
        justify-content: center;
        font-size: 20px;
        height: 210px;
        width: 700px;
        background-color: white;
        color: black;
        margin-bottom: 100px;
    }
    .container{
        display: flex;
        justify-content: center;
        align-items: center;
    }
    .img-section{
        margin-top: 150px;
    }
    tr:nth-child(1){
        background-color:  rgb(139, 139, 138);
    }
    tr:nth-child(3){
        background-color:   rgb(139, 139, 138);
    }
    tr:nth-child(5){
        background-color:   rgb(139, 139, 138);
    }
    tr:nth-child(7){
        background-color:   rgb(139, 139, 138);
    }
    h1{
    	height: 200px;
        width: 200px;
        color:purple;
        display:flex;
        justify-content:center;
        text-align:center;
        border-radius:50%;
        align-items:center;
        text-transform:capitalize;
    	font-size: 100px;
    	background-color: white;
    }
</style>
</html>