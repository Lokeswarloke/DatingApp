package com.datingapp.dto;

public class UserProfile {
    private String username;
    private String fullName;
    private String gender;
    private int age;
    private String bio;
    private String hobbies;
    private String job;
    private String location;
    private String email;
    
    // Default constructor
    public UserProfile() {}
    
    // Parameterized constructor
    public UserProfile(String username, String fullName, String gender, int age, String bio, 
                      String hobbies, String job, String location) {
        this.username = username;
        this.fullName = fullName;
        this.gender = gender;
        this.age = age;
        this.bio = bio;
        this.hobbies = hobbies;
        this.job = job;
        this.location = location;
    }
    
    
    public String getEmail() {
		return email;
	}

	// Getters and Setters
    public String getUsername() {
        return username;
    }
    
    public void setUsername(String username) {
        this.username = username;
    }
    
    public String getFullName() {
        return fullName;
    }
    
    public void setFullName(String fullName) {
        this.fullName = fullName;
    }
    
    public String getGender() {
        return gender;
    }
    
    public void setGender(String gender) {
        this.gender = gender;
    }
    
    public int getAge() {
        return age;
    }
    
    public void setAge(int age) {
        this.age = age;
    }
    
    public String getBio() {
        return bio;
    }
    
    public void setBio(String bio) {
        this.bio = bio;
    }
    
    public String getHobbies() {
        return hobbies;
    }
    
    public void setHobbies(String hobbies) {
        this.hobbies = hobbies;
    }
    
    public String getJob() {
        return job;
    }
    
    public void setJob(String job) {
        this.job = job;
    }
    
    public String getLocation() {
        return location;
    }
    
    public void setLocation(String location) {
        this.location = location;
    }
    
    
    
    @Override
    public String toString() {
        return "UserProfile{" +
                "username='" + username + '\'' +
                ", fullName='" + fullName + '\'' +
                ", gender='" + gender + '\'' +
                ", age=" + age +
                ", location='" + location + '\'' +
                '}';
    }

	public void setEmail(String string) {
		this.email=string;
		
	}
}