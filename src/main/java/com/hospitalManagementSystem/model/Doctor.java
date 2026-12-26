package com.hospitalManagementSystem.model;

public class Doctor {
	
	private int doctor_Id;
	private String doctor_Name;
	private String specalization;
	private int opd_Room_No;
	private int contact_No;
	
//	doctor id
	public int getDoctor_Id() {
		return doctor_Id;
	}
	
	public void setDoctor_Id(int doctor_Id) {
		this.doctor_Id = doctor_Id;
	}
	
//	doctor name
	public String getDoctor_Name() {
		return doctor_Name;
	}
	
	public void setDoctor_Name(String doctor_Name) {
		this.doctor_Name = doctor_Name;
	}
	
//	doctor specialization
	public String getSpecalization() {
		return specalization;
	}
	
	public void setSpecalization(String specalization) {
		this.specalization = specalization;
	}
	
//	doctor opd room no
	public int getOpd_Room_No() {
		return opd_Room_No;
	}
	
	public void setOpd_Room_No(int opd_Room_No) {
		this.opd_Room_No = opd_Room_No;
	}
	
//	doctor contact no
	public int getContact_No() {
		return contact_No;
	}
	
	public void setContact_No(int contact_No) {
		this.contact_No = contact_No;
	}
	
}
