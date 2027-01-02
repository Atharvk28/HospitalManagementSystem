package com.hospitalManagementSystem.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.hospitalManagementSystem.config.JDBC_Connection;
import com.hospitalManagementSystem.model.Patient;

public class PatientDao {

//	Insert Patient into database
	public boolean savePatient(Patient patient) {
		
		final String QUERY = "INSERT INTO patients(name, age, gender, contactNo, address) VALUES (?, ?, ?, ?, ?)";
		
		try(Connection con = JDBC_Connection.getConnection();
				PreparedStatement ps = con.prepareStatement(QUERY)){
			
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
		
		final String QUERY = "SELECT  FROM patients LIMIT ? OFFSET ?";
		
		List<Patient> patients = new ArrayList<>();
		
		try(Connection con = JDBC_Connection.getConnection();
				PreparedStatement ps = con.prepareStatement(QUERY)){
			
			ps.setInt(1, pageSize);
			ps.setInt(2, offset);
			
			ResultSet rs = ps.getResultSet();
			
			while(rs.next()) {
				Patient patient = new Patient();
				
				patient.setPatient_Id(rs.getInt("id"));
				patient.setPatient_Name(rs.getString("name"));
				patient.setAge(rs.getInt("age"));
				patient.setGender(rs.getString("gender"));
				patient.setContact_No(rs.getString("contactNO"));
				patient.setAddress(rs.getString("address"));
				
				patients.add(patient);	
			}
		}catch(Exception e) {
				System.out.print("displayPatient : " + e.getMessage());
			}
		
		return patients;
	}

//	Find patient by id
	public Patient findById(int patient_id) {
		
		final String QUERY = "SELECT * FROM patients WHERE id = ? ";
		
		Patient patient = new Patient();
		
		try(Connection con = JDBC_Connection.getConnection();
				PreparedStatement ps = con.prepareStatement(QUERY)){
			
			ResultSet rs = ps.getResultSet();
			
			while(rs.next()) {
				patient.setPatient_Id(rs.getInt("id"));
				patient.setPatient_Name(rs.getString("name"));
				patient.setAge(rs.getInt("age"));
				patient.setGender(rs.getString("gender"));
				patient.setContact_No(rs.getString("contactNo"));
				patient.setAddress(rs.getString("address"));
			}
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		return patient;
	}


}
