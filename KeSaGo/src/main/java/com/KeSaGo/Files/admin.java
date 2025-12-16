package com.KeSaGo.Files;

public class admin {
	
	private int id;
	private String name;
	private String password;
	private String dateReistered;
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
	public String getPassword() {
		return password;
	}
	public void setPassword(String password) {
		this.password = password;
	}
	public String getDateReistered() {
		return dateReistered;
	}
	public void setDateReistered(String dateReistered) {
		this.dateReistered = dateReistered;
	}
	public admin(int id, String name, String password, String dateReistered) {
		super();
		this.id = id;
		this.name = name;
		this.password = password;
		this.dateReistered = dateReistered;
	}
	
	
}
