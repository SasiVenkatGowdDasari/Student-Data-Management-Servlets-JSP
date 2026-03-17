<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Search Student By Id</title>
<link rel="stylesheet" href="selectById.css">
</head>
<body>

<div class="search-section">
    <h1>Find Student</h1>
    <p>Enter the unique Student ID to view the full profile.</p>
    <form method="get"> <div class="search-group">
            <input type="text" name="id" placeholder="e.g. 101" required 
                   value="<%= request.getParameter("id") != null ? request.getParameter("id") : "" %>">
            <button type="submit">Search</button>
        </div>
    </form>
    <div class="footer-links">
            <a href="homePage.jsp">Back to Admin Dashboard</a>
        </div>
</div>

<div class="result-container">
<%
    String id = request.getParameter("id");
    
    if(id != null && !id.trim().isEmpty()){
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/jdbc?user=root&password=sasi");
            
            // Assuming your ID column is named 'id'
            PreparedStatement pre = con.prepareStatement("select * from student_details where id = ?");
            pre.setString(1, id);
            ResultSet rs = pre.executeQuery();
            
            if(rs.next()) {
                String name = rs.getString("name");
%>
    <div class="profile-card" style="max-width: 400px; width: 100%;">
        <div class="card-header">
            <div class="avatar-circle">
                <%= name != null && !name.isEmpty() ? name.substring(0,1).toUpperCase() : "?" %>
            </div>
            <h3><%= name %></h3>
            <p class="subtitle">ID: <%= id %> | <%= rs.getString("course") %></p>
        </div>
        
        <div class="card-body">
            <div class="info-row"><span class="label">Email</span><span class="value"><%= rs.getString("email") %></span></div>
            <div class="info-row"><span class="label">Phone</span><span class="value"><%= rs.getString("mobile") %></span></div>
            <div class="info-row"><span class="label">Department</span><span class="value"><%= rs.getString("department") %></span></div>
            <div class="info-row"><span class="label">Gender</span><span class="value"><%= rs.getString("gender") %></span></div>
            <div class="info-row address-row">
                <span class="label">Address</span>
                <span class="value"><%= rs.getString("address") %></span>
            </div>
        </div>
<%--         <div class="card-footer">
            <a href="studentUpdate.jsp?id=<%= id %>" class="btn-sm">Edit</a>
        </div> --%>
    </div>
<%
            } else {
                out.println("<div class='alert warning'>No student found with ID: <b>" + id + "</b></div>");
            }
            con.close();
        } catch(Exception e) {
            out.println("<div class='alert error'>Error: " + e.getMessage() + "</div>");
        }
    }
%>
</div>

</body>
</html>