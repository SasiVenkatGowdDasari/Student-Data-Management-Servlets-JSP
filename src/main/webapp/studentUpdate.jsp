<%@page import="java.sql.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Update Student Details</title>
    <link rel="stylesheet" href="studentUpdate.css">
</head>
<body>

<div class="update-container">
    <div class="header-box">
        <h1>Student Update Portal</h1>
        <p>Enter Student ID to modify records</p>
    </div>

    <div class="search-card">
        <form method="get" class="search-form">
            <input type="number" name="id" placeholder="Enter Student ID" required value="<%= request.getParameter("id") != null ? request.getParameter("id") : "" %>">
            <button type="submit" class="btn-search">Load Data</button>
        </form>
    </div>

    <%
    String id = request.getParameter("id");
    String hiddenUpdateCheck = request.getParameter("updateTrigger");

    if (hiddenUpdateCheck != null && hiddenUpdateCheck.equals("true")) {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/jdbc?user=root&password=sasi");
            
            String updateQuery = "UPDATE student_details SET name=?, email=?, mobile=?, dob=?, gender=?, course=?, department=?, hobbies=?, address=? WHERE id=?";
            PreparedStatement psUpdate = con.prepareStatement(updateQuery);
            psUpdate.setString(1, request.getParameter("name"));
            psUpdate.setString(2, request.getParameter("email"));
            psUpdate.setString(3, request.getParameter("mobile"));
            psUpdate.setString(4, request.getParameter("dob"));
            psUpdate.setString(5, request.getParameter("gender"));
            psUpdate.setString(6, request.getParameter("course"));
            psUpdate.setString(7, request.getParameter("department"));
            psUpdate.setString(8, request.getParameter("hobbies"));
            psUpdate.setString(9, request.getParameter("address"));
            psUpdate.setInt(10, Integer.parseInt(id));

            int rowCount = psUpdate.executeUpdate();
            if (rowCount > 0) {
                out.println("<script>alert('Student Details Updated Successfully!'); window.location.href='homePage.jsp';</script>");
            }
            con.close();
        } catch (Exception e) {
            out.println("<div class='alert error'>Update Error: " + e.getMessage() + "</div>");
        }
    }

    if (id != null && !id.isEmpty()) {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/jdbc?user=root&password=sasi");
            PreparedStatement psFetch = con.prepareStatement("SELECT * FROM student_details WHERE id = ?");
            psFetch.setInt(1, Integer.parseInt(id));
            ResultSet rs = psFetch.executeQuery();

            if (rs.next()) {
    %>
    <div class="edit-card">
        <form method="post">
            <input type="hidden" name="updateTrigger" value="true">
            <input type="hidden" name="id" value="<%= rs.getInt("id") %>">

            <div class="input-grid">
                <div class="input-group">
                    <label>Full Name</label>
                    <input type="text" name="name" value="<%= rs.getString("name") %>" required>
                </div>
                <div class="input-group">
                    <label>Email Address</label>
                    <input type="email" name="email" value="<%= rs.getString("email") %>" required>
                </div>
                <div class="input-group">
                    <label>Mobile Number</label>
                    <input type="text" name="mobile" value="<%= rs.getString("mobile") %>" required>
                </div>
                <div class="input-group">
                    <label>Date of Birth</label>
                    <input type="date" name="dob" value="<%= rs.getString("dob") %>" required>
                </div>
                <div class="input-group">
                    <label>Gender</label>
                    <select name="gender">
                        <option value="Male" <%= rs.getString("gender").equalsIgnoreCase("Male") ? "selected" : "" %>>Male</option>
                        <option value="Female" <%= rs.getString("gender").equalsIgnoreCase("Female") ? "selected" : "" %>>Female</option>
                    </select>
                </div>
                <div class="input-group">
                    <label>Course</label>
                    <input type="text" name="course" value="<%= rs.getString("course") %>" required>
                </div>
                <div class="input-group">
                    <label>Department</label>
                    <input type="text" name="department" value="<%= rs.getString("department") %>" required>
                </div>
                <div class="input-group">
                    <label>Hobbies</label>
                    <input type="text" name="hobbies" value="<%= rs.getString("hobbies") %>">
                </div>
            </div>
            
            <div class="input-group full-width">
                <label>Address</label>
                <textarea name="address" rows="3" required><%= rs.getString("address") %></textarea>
            </div>

            <div class="form-actions">
                <button type="submit" class="btn-submit">Save Changes</button>
                <a href="homePage.jsp" class="btn-back">Cancel</a>
            </div>
        </form>
    </div>
    <%
            } else {
                out.println("<div class='alert warning'>Student ID " + id + " not found!</div>");
            }
            con.close();
        } catch (Exception e) {
            out.println("<div class='alert error'>Fetch Error: " + e.getMessage() + "</div>");
        }
    }
    %>
</div>

</body>
</html>