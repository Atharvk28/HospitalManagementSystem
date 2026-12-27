package com.hospitalManagementSystem.model;

public class Patient {
	
	private int patient_Id;
	private String patient_Name;
	private int age;
	private String gender;
	private String mobile_No;
	private String address;
	
//	patient id
	public int getPatient_Id() {
		return patient_Id;
	}

	public void setPatient_Id(int patient_Id) {
		this.patient_Id = patient_Id;
	}
	
//	patient name
	public String getPatient_Name() {
		return patient_Name;
	}
	
	public void setPatient_Name(String patient_Name) {
		this.patient_Name = patient_Name;
	}
	
//	patient age
	public int getAge() {
		return age;
	}
	
	public void setAge(int age) {
		this.age = age;
	}
	
//	patient gender
	public String getGender() {
		return gender;
	}
	
	public void setGender(String gender) {
		this.gender = gender;
	}
	
//	patient mobile No
	public String getMobile_No() {
		return mobile_No;
	}
	
	public void setMobile_No(String mobile_No) {
		this.mobile_No = mobile_No;
	}
	
//	patient address
	public String getAddress() {
		return address;
	}
	
	public void setAddress(String address) {
		this.address = address;
	}
	
	
	
}
