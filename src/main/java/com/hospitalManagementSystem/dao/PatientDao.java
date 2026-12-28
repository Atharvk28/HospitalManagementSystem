package com.hospitalManagementSystem.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.hospitalManagementSystem.config.JDBC_Connection;
import com.hospitalManagementSystem.model.Patient;

public class PatientDao {

//	Insert Patient into database
	public boolean savePatient(Patient patient) {
		
		String query= "INSERT INTO patients(name, age, gender, contactNo, address) VALUES (?, ?, ?, ?, ?)";
		
		try(Connection con = JDBC_Connection.getConnection();
				PreparedStatement ps = con.prepareStatement(query)){
			
			ps.setString(1, patient.getPatient_Name());
			ps.setInt(2, patient.getAge());
			ps.setString(3, patient.getGender());
			ps.setString(4, patient.getContact_No());
			ps.setString(5, patient.getAddress());
			
			return ps.executeUpdate() > 0;
			
			
			
		}catch(Exception e) {
			System.out.print("savePatient class : "+ e.getMessage());
		}
		
		return false;
	}


//	Display all patients from database
	public List<Patient> displayPatient(int pageSize, int offset){
		
		String query = "SELECT  FROM patients LIMIT ? OFFSET ?";
		
		List<Patient> patients = new ArrayList<>();
		
		try(Connection con = JDBC_Connection.getConnection();
				PreparedStatement ps = con.prepareStatement(query);){
			
			ps.setInt(1, pageSize);
			ps.setInt(2, offset);
			
			ResultSet rs = ps.getResultSet();
			
			while(rs.next()) {
				Patient patient = new Patient();
				
				patient.setPatient_Id(rs.getInt("id"));
				patient.setPatient_Name(rs.getString("name"));
				patient.setAge(rs.getInt("age"));
				patient.setGender(rs.getString("genderz"));
				patient.setContact_No(rs.getString("contactNO"));
				patient.setAddress(rs.getString("address"));
				
				patients.add(patient);	
			}
		}catch(Exception e) {
				System.out.print("displayPatient : " + e.getMessage());
			}
		return null;
	}



}
