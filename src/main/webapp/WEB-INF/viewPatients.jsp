<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page imoprt=" java.sql.Connection;" %>
	<%@	page import=" java.sql.PreparedStatement;" %>
		import java.sql.ResultSet;
		import java.sql.SQLException;
		import java.util.ArrayList;
		import java.util.List;"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>

 <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f6f9;
            margin: 0;
            padding: 20px;
        }

        .container {
            width: 90%;
            margin: 30px auto;
            background: white;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }

        h2 {
            text-align: center;
            color: #2c3e50;
            margin-bottom: 25px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th, td {
            border: 1px solid #ddd;
            padding: 12px;
            text-align: center;
        }

        th {
            background-color: #2471a3;
            color: white;
        }

        tr:nth-child(even) {
            background-color: #f2f2f2;
        }

        tr:hover {
            background-color: #eaf2f8;
        }

        .no-data {
            text-align: center;
            color: #888;
            padding: 20px;
        }

        .back-btn {
            display: inline-block;
            margin-top: 20px;
            padding: 10px 20px;
            background-color: #2471a3;
            color: white;
            text-decoration: none;
            border-radius: 5px;
        }

        .back-btn:hover {
            background-color: #1a5276;
        }
    </style>

</head>
<body>

<div class="container">

    <h2>Patient Details</h2>

    <table>

        <thead>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Age</th>
                <th>Gender</th>
                <th>Contact No.</th>
                <th>Address</th>
            </tr>
        </thead>

        <tbody>

            <%
          	
        		final String QUERY = "SELECT * FROM patients";
        		

        		try(Connection con = JDBC_Connection.getConnection();
        				PreparedStatement ps = con.prepareStatement(QUERY)){
        			

        			ResultSet rs = ps.getResultSet();
        			
        			}
        		}catch(Exception e) {
        				System.out.print("displayPatient : " + e.getMessage());
        			}
        		
        	

            %>

            <% 

            
                while(rs.next()) {
            %>

                <tr>
                    <td><%= rs.getInt("id") %></td>
                    <td><%= rs.getString("name") %></td>
                    <td><%= rs.getInt("age") %></td>
                    <td><%= rs.getString("gender") %></td>
                    <td><%= rs.getString("contactNo") %></td>
                    <td><%= rs.getString("address") %></td>
                </tr>

            <%
                }
            %>

            

            <%
                if(rs == null)
                {
            %> 	
                	
              <h3>No patient recordsfound.</h3>
              
               <% }  %>

        </tbody>

    </table>

    
    <a href="index.jsp" class="back-btn">Back to Home</a>

</div>

</body>

</html>