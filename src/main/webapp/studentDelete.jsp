<%@page import="java.sql.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Delete Student Record</title>
    <link rel="stylesheet" href="studentDelete.css">
</head>
<body>

<div class="delete-container">
    <div class="header-box">
        <h1>Delete Student Record</h1>
        <p>Search for a student to remove them from the system</p>
    </div>

    <div class="search-card">
        <form method="get" class="search-form">
            <input type="number" name="id" placeholder="Enter Student ID to Delete" required 
                   value="<%= request.getParameter("id") != null ? request.getParameter("id") : "" %>">
            <button type="submit" class="btn-search">Verify ID</button>
        </form>
    </div>

    <%
    String id = request.getParameter("id");
    String confirmDelete = request.getParameter("confirmDelete");

    // Logic: Execute Deletion after confirmation
    if (confirmDelete != null && confirmDelete.equals("true")) {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/jdbc?user=root&password=sasi");
            
            PreparedStatement psDelete = con.prepareStatement("DELETE FROM student_details WHERE id = ?");
            psDelete.setInt(1, Integer.parseInt(id));

            int result = psDelete.executeUpdate();
            if (result > 0) {
                out.println("<script>alert('Student Record Deleted Successfully!'); window.location.href='homePage.jsp';</script>");
            }
            con.close();
        } catch (Exception e) {
            out.println("<div class='alert error'>Deletion Error: " + e.getMessage() + "</div>");
        }
    }

    // Step 2: Show Profile Card for Confirmation
    if (id != null && !id.isEmpty()) {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/jdbc?user=root&password=sasi");
            PreparedStatement psFetch = con.prepareStatement("SELECT * FROM student_details WHERE id = ?");
            psFetch.setInt(1, Integer.parseInt(id));
            ResultSet rs = psFetch.executeQuery();

            if (rs.next()) {
                String name = rs.getString("name");
    %>
    <div class="confirm-box">
        <h3 class="warning-text">⚠️ Are you sure you want to delete this record?</h3>
        
        <div class="profile-card">
            <div class="card-header">
                <div class="avatar-circle"><%= name.substring(0,1).toUpperCase() %></div>
                <h2><%= name %></h2>
                <p><%= rs.getString("course") %> | <%= rs.getString("department") %></p>
            </div>
            <div class="card-body">
                <p><strong>Email:</strong> <%= rs.getString("email") %></p>
                <p><strong>Mobile:</strong> <%= rs.getString("mobile") %></p>
            </div>
        </div>

        <form method="post" class="action-buttons">
            <input type="hidden" name="id" value="<%= id %>">
            <input type="hidden" name="confirmDelete" value="true">
            <button type="submit" class="btn-delete">Yes, Delete Permanently</button>
            <a href="homePage.jsp" class="btn-cancel">No, Cancel</a>
        </form>
    </div>
    <%
            } else {
                out.println("<div class='alert warning'>No student found with ID: " + id + "</div>");
            }
            con.close();
        } catch (Exception e) {
            out.println("<div class='alert error'>Error: " + e.getMessage() + "</div>");
        }
    }
    %>
</div>

</body>
</html>