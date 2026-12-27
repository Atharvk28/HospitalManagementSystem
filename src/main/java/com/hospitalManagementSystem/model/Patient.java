package com.hospitalManagementSystem.model;

public class Patient {
	
	private int patient_Id;
	private String patient_Name;
	private int age;
	private String gender;
	private String contact_No;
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
	public String getContact_No() {
		return contact_No;
	}
	
	public void setContact_No(String contact_No) {
		this.contact_No = contact_No;
	}
	
//	patient address
	public String getAddress() {
		return address;
	}
	
	public void setAddress(String address) {
		this.address = address;
	}
	
	
}
