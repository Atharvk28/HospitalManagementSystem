package com.hospitalManagementSystem.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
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
	public List<Patient> displayPatient(){
		
		String query = "SELECT  FROM patients";
		
		try(Connection con = JDBC_Connection.getConnection();
				PreparedStatement ps = con.prepareStatement(query);){
			
			ResultSet rs = ps.getResultSet();
			
			
			
			while(rs.next()) {
				Patient patient = new Patient();
				
				patient.setPatient_Id(rs.getInt("id"));
				patient.setPatient_Name(rs.getString("name"));
				patient.setAge(rs.getInt("age"));
				patient.setGender(rs.getString("genderz"));
				patient.setContact_No(rs.getString("contactNO"));
				patient.setAddress(rs.getString("address"));
				
				
			
				
			}
		}catch(Exception e) {
				
			}
		return null;
	}
}
