package com.hospitalManagementSystem.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import com.hospitalManagementSystem.dao.PatientDao;
import com.hospitalManagementSystem.model.Patient;

/**
 * Servlet implementation class CreatePatient
 */
@WebServlet("/CreatePatient")
public class CreatePatient extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
   
	Patient patient = new Patient();
	boolean isSaved = false;
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		PatientDao patientdao = new PatientDao();
		
		String name = request.getParameter("full_name");
		int age = Integer.parseInt(request.getParameter("age"));
		String gender = request.getParameter("gender");
		String contactNo = request.getParameter("phone");
		String address = request.getParameter("address");
		
		patient.setPatient_Name(name);
		patient.setAge(age);
		patient.setGender(gender);
		patient.setContact_No(contactNo);
		patient.setAddress(address);
		
		 isSaved = patientdao.savePatient(patient);
		
		
		
	}
	
	protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException{
		
		
	}
	

}
