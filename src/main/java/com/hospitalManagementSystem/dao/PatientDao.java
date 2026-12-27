package com.hospitalManagementSystem.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;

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
			ps.setString(4, patient.getMobile_No());
			ps.setString(5, patient.getAddress());
			
			return ps.executeUpdate() > 0;
			
			
			
		}catch(Exception e) {
			System.out.print("savePatient class : "+ e.getMessage());
		}
		
		return false;
	}
}
