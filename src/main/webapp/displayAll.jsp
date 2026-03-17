<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Viewing all registered students</title>
<link href="displayAll.css" rel="stylesheet">
</head>
<body>
<div class="dashboard-container">
    <div class="header-section">
        <h1>Student Directory</h1>
        <p>Viewing all registered students</p>
    </div>

    <div class="cards-grid">
    <%
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/jdbc?user=root&password=sasi");
            
            // 1. We select all records for the "Display All" page
            PreparedStatement pre = con.prepareStatement("select * from student_details");
            ResultSet rs = pre.executeQuery();
            
            // 2. The WHILE loop is key to showing multiple cards
            while(rs.next()) {
                String name = rs.getString("name");
                String course = rs.getString("course");
                String dept = rs.getString("department");
    %>
        <div class="profile-card">
            <div class="card-header">
                <div class="avatar-circle">
                    <%= name != null && !name.isEmpty() ? name.substring(0,1).toUpperCase() : "?" %>
                </div>
                <h3><%= name %></h3>
                <p class="subtitle"><%= course %> · <%= dept %></p>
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
                <div class="info-row address-row">
                    <span class="label">Address</span>
                    <span class="value"><%= rs.getString("address") %></span>
                </div>
            </div>
		<%-- <div class="card-footer">
                <a href="editStudent.jsp?email=<%= rs.getString("email") %>" class="btn-sm">Edit</a>
                <a href="deleteStudent.jsp?email=<%= rs.getString("email") %>" class="btn-sm btn-del">Delete</a>
            </div> --%>
        </div>
    <%
            } // End of while loop
            con.close();
        } catch(Exception e) {
            out.println("<div class='alert error'>Error: " + e.getMessage() + "</div>");
        }
    %>
    </div>
</div>
</body>
</html>