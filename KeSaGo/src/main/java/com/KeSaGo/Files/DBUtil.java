package com.KeSaGo.Files;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;


public class DBUtil{
	final static String name = "root";
	final static String url = "jdbc:mysql://localhost:3306/kesago";
	final static String pass = "sagar@120";
	final static String className = "com.mysql.cj.jdbc.Driver";
	static Connection connection;
	
	public static List<User> getUsers() {
		
		List<User> userList = new ArrayList<User>();
		
		String query = "select * from users";
		
		
		
		try {
			Class.forName(DBUtil.className);
			Connection connection = DriverManager.getConnection(DBUtil.url,DBUtil.name,DBUtil.pass);
			PreparedStatement psmt = connection.prepareStatement(query);
			ResultSet rs = psmt.executeQuery();
			while(rs.next()) {
				int id = Integer.parseInt(rs.getString(1));
				String name = rs.getString(2);
				String phno = rs.getString(3);
				String dob = rs.getString(4);
				String email = rs.getString(5);
				String password = rs.getString(6);
				String RegisteredDate =  rs.getString(7);
				String img = rs.getString(8);
				String address = rs.getString(9);
				userList.add(new User(id,name,phno,dob,email,password,img,address,RegisteredDate));
			}
		}
		catch (Exception e) {
			e.printStackTrace();
		}
		return userList;
		
	}	
	
	public static List<Food> getfoodLlist(){
		List<Food> foodList = new ArrayList<Food>();
		
		
		try {
			Class.forName(DBUtil.className);
			Connection connection = DriverManager.getConnection(DBUtil.url,DBUtil.name,DBUtil.pass);
			String Query = "select * from food";
			PreparedStatement psmt = connection.prepareStatement(Query);
			ResultSet rs = psmt.executeQuery();
			
			while (rs.next()) {
				int id = Integer.parseInt(rs.getString(1));
				String name = rs.getString(2);
				String type = rs.getString(3);
				String price = rs.getString(4);
				int restId = Integer.parseInt(rs.getString(5));
				String img = rs.getString(6);
				foodList.add(new Food(id,name, type, price,restId,img));
			}
		} catch (Exception e) {
			// TODO: handle exception
		}
		
		
		return foodList;
	}
	
	public static List<admin> getAdminList(){
		List<admin> adminList = new ArrayList<admin>();
		
		try {
			Class.forName(DBUtil.className);
			Connection connection = DriverManager.getConnection(DBUtil.url,DBUtil.name,DBUtil.pass);
			String Query = "select * from admins";
			PreparedStatement psmt = connection.prepareStatement(Query);
			ResultSet rs = psmt.executeQuery();
			
			while (rs.next()) {
				int id = Integer.parseInt(rs.getString(1));
				String name = rs.getString(2);
				String password = rs.getString(3);
				String DateRegistered = rs.getString(4);
				adminList.add( new admin(id,name,password,DateRegistered));
			}
		} catch (Exception e) {
			// TODO: handle exception
		}
		
		return adminList;
	}
	
	public static List<Restaurant> getRestaurantList(){
		List<Restaurant> restaurantList = new ArrayList<Restaurant>();
		try {
			Class.forName(DBUtil.className);
			Connection connection = DriverManager.getConnection(DBUtil.url,DBUtil.name,DBUtil.pass);
			String Query = "select * from restaurants";
			PreparedStatement psmt = connection.prepareStatement(Query);
			ResultSet rs = psmt.executeQuery();
			while(rs.next()) {
				int id = Integer.parseInt(rs.getString(1));
				String name = rs.getString(2);
				String phno = rs.getString(3);
				String email = rs.getString(4);
				String password = rs.getString(5);
				String address = rs.getString(6);
				String dateJoined = rs.getString(7);
				String img = rs.getString(8);
				String desc = rs.getString(9);
				String type = rs.getString(10);
				String status = rs.getString(11);
				restaurantList.add(new Restaurant(id, name, phno, email, password, address, dateJoined, img,desc ,type,status));
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		
		return restaurantList;
	}
//	public static List<User> getUserActivity (){
//		List<User> userActivityList = new ArrayList<User>();
//		try {
//			Class.forName(DBUtil.className);	
//			Connection connection = DriverManager.getConnection(DBUtil.url,DBUtil.name,DBUtil.pass);
//			String query = "select * from logins";
//			PreparedStatement psmt = connection.prepareStatement(query);
//			ResultSet rs = psmt.executeQuery();
//			while()
//		} catch (Exception e) {
//			// TODO: handle exception
//		}
//		
//		return userActivityList;
//	}
	
public static void main(String[] args) throws ClassNotFoundException, SQLException {		
	
	}
}
