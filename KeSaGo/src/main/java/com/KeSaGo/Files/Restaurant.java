package com.KeSaGo.Files;

public class Restaurant {
	 private int id ;
	 private String name ;
	 private String phno;
	 private String email;
	 private String password;
	 private String address;
	 private String date;
	 private String img;
	 private String desc;
	 private String type;
	 private String status;
	 
	
	
	
	
	public Restaurant(int id, String name, String phno, String email, String password, String address, String date,
			String img, String desc, String type, String status) {
		super();
		this.id = id;
		this.name = name;
		this.phno = phno;
		this.email = email;
		this.password = password;
		this.address = address;
		this.date = date;
		this.img = img;
		this.desc = desc;
		this.type = type;
		this.status = status;
	}



	public String getStatus() {
		return status;
	}



	public void setStatus(String status) {
		this.status = status;
	}



	public int getId() {
		return id;
	}
	public void setId(int id) {
		this.id = id;
	}
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	public String getPhno() {
		return phno;
	}
	public void setPhno(String phno) {
		this.phno = phno;
	}
	public String getEmail() {
		return email;
	}
	public void setEmail(String email) {
		this.email = email;
	}
	public String getPassword() {
		return password;
	}
	public void setPassword(String password) {
		this.password = password;
	}
	public String getAddress() {
		return address;
	}
	public void setAddress(String address) {
		this.address = address;
	}
	public String getDate() {
		return date;
	}
	public void setDate(String date) {
		this.date = date;
	}
	public String getImg() {
		return img;
	}
	public void setImg(String img) {
		this.img = img;
	}
	public String getDesc() {
		return desc;
	}
	 public void setDesc(String desc) {
		 this.desc = desc;
	 }

	 
	public String getType() {
		return type;
	}
	 public void setType(String type) {
		 this.type = type;
	 }
	public static void main(String[] args) {
		
	}
	 
	 
}
