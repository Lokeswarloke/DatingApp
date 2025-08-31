package com.datingapp.dto;

public class Dater {
	String username;
	String fullname;
	long phone;
	String email;
	int age;
	String gender;
	String password;
	public Dater(String username, String fullname, long phone, String email, int age, String gender, String password) {
		super();
		this.username = username;
		this.fullname = fullname;
		this.phone = phone;
		this.email = email;
		this.age = age;
		this.gender = gender;
		this.password = password;
	}
	public Dater(){
		super();
	}
	public String getUsername() {
		return username;
	}
	public void setUsername(String username) {
		this.username = username;
	}
	public String getFullname() {
		return fullname;
	}
	public void setFullname(String fullname) {
		this.fullname = fullname;
	}
	public long getPhone() {
		return phone;
	}
	public void setPhone(long phone) {
		this.phone = phone;
	}
	public String getEmail() {
		return email;
	}
	public void setEmail(String email) {
		this.email = email;
	}
	public int getAge() {
		return age;
	}
	public void setAge(int age) {
		this.age = age;
	}
	public String getGender() {
		return gender;
	}
	public void setGender(String gender) {
		this.gender = gender;
	}
	public String getPassword() {
		return password;
	}
	public void setPassword(String password) {
		this.password = password;
	}
	
	
}
