package com.hospitalManagementSystem.model;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalTime;

public class Appointments {
	
	private int appoiintment_Id;
	private int patient_id;
	private int doctor_Id;
	private LocalDate appointment_date;
	private LocalTime appointment_Time;
	
	
	private String reasonForVisit;
	
	private Status status;
	private BigDecimal fees;
	private String paymentStatus;
	
//	appointment id
	public int getAppoiintment_Id() {
		return appoiintment_Id;
	}
	
	public void setAppoiintment_Id(int appoiintment_Id) {
		this.appoiintment_Id = appoiintment_Id;
	}
	
//	patient id
	public int getPatient_id() {
		return patient_id;
	}
	
	public void setPatient_id(int patient_id) {
		this.patient_id = patient_id;
	}
	
//	doctor id
	public int getDoctor_Id() {
		return doctor_Id;
	}
	
	public void setDoctor_Id(int doctor_Id) {
		this.doctor_Id = doctor_Id;
	}
	
//	appointment date
	public LocalDate getAppointment_date() {
		return appointment_date;
	}
	
	public void setAppointment_date(LocalDate appointment_date) {
		this.appointment_date = appointment_date;
	}
	
//	appointment time
	public LocalTime getAppointment_Time() {
		return appointment_Time;
	}
	
	public void setAppointment_Time(LocalTime appointment_Time) {
		this.appointment_Time = appointment_Time;
	}
	
//	reason for visit
	public String getReasonForVisit() {
		return reasonForVisit;
	}
	
	public void setReasonForVisit(String reasonForVisit) {
		this.reasonForVisit = reasonForVisit;
	}
	
//	appointment status
	public Status getStatus() {
		return status;
	}
	
	public void setStatus(Status status) {
		this.status = status;
	}
	
//	appointment fees
	public BigDecimal getFees() {
		return fees;
	}
	
	public void setFees(BigDecimal fees) {
		this.fees = fees;
	}
	
//	payment status
	public String getPaymentStatus() {
		return paymentStatus;
	}
	
	public void setPaymentStatus(String paymentStatus) {
		this.paymentStatus = paymentStatus;
	}
	
	
	

}

enum Status{
	SCHEDULED,
	COMPLETED,
	CANCALLED,
	NO_SHOW;
}
