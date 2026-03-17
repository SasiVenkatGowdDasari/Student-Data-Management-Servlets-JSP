<%@page import="java.sql.ResultSetMetaData"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.DriverManager"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Home Page</title>
<link href="studentHomePage.css" rel="stylesheet">
</head>
<body>
<div class="card-wrapper">
<%
    String email = (String)request.getAttribute("student_email"); 

    if(email != null){
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/jdbc?user=root&password=sasi");
            PreparedStatement pre = con.prepareStatement("select * from student_details where email=?");
            pre.setString(1, email);
            
            ResultSet rs = pre.executeQuery();
            
            if(rs.next()) {
                String name = rs.getString("name");
                String course = rs.getString("course");
                String dept = rs.getString("department");
    %>
    <div class="profile-card">
        <div class="card-header">
            <div class="avatar-circle">
                <%= name.substring(0,1).toUpperCase() %>
            </div>
            <h2><%= name %></h2>
            <p class="subtitle"><%= course %> | <%= dept %></p>
        </div>
        
        <div class="card-body">
            <div class="info-row">
                <span class="label">Email</span>
                <span class="value"><%= rs.getString("email") %></span>
            </div>
            <div class="info-row">
                <span class="label">Phone</span>
                <span class="value"><%= rs.getString("mobile") %></span>
            </div>
            <div class="info-row">
                <span class="label">DOB</span>
                <span class="value"><%= rs.getString("dob") %></span>
            </div>
            <div class="info-row">
                <span class="label">Gender</span>
                <span class="value"><%= rs.getString("gender") %></span>
            </div>
            <div class="info-row">
                <span class="label">Hobbies</span>
                <span class="value"><%= rs.getString("hobbies") %></span>
            </div>
            <div class="info-row address-row">
                <span class="label">Address</span>
                <span class="value"><%= rs.getString("address") %></span>
            </div>
        </div>

        <!-- <div class="card-footer">
            <button onclick="location.href='studentUpdate.jsp'" class="btn-edit">Edit Profile</button>
            <button onclick="location.href='logout.jsp'" class="btn-logout">Logout</button>
        </div> -->
    </div>
    <%
            } else {
                out.println("<div class='msg error'>No records found.</div>");
            }
            con.close();
        } catch(Exception e) {
            out.println("<div class='msg error'>Error: " + e.getMessage() + "</div>");
        }
    }
    %>
</div>
</body>
</html>