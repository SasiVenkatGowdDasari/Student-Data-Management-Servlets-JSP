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
<title>Admin Registration Page</title>
<link href="adminCreation.css" rel="stylesheet">
</head>
<body>
<div class="admin-container">
    <div class="admin-card">
        <div class="icon-header">
            <div class="shield-icon">🛡️</div>
        </div>
        <h1>Create Admin Account</h1>
        <p class="subtitle">Set up new administrative privileges</p>
        
        <form method="post">
            <div class="form-group">
                <label>Administrator Email</label>
                <input type="email" name="email" required placeholder="admin@system.com">
            </div>
            
            <div class="form-group">
                <label>Access Password</label>
                <input type="password" name="pass" required placeholder="••••••••">
            </div>
            
            <button type="submit" class="btn-create">Initialize Admin</button>
        </form>
        <div class="footer-links">
            <a href="homePage.jsp">Back to Admin Dashboard</a>
        </div>
        <div class="footer-links">
            <a href="adminLogin.jsp">Back to Login</a>
        </div>

        <%-- Java logic remains here --%>
        <%
        String email = request.getParameter("email");
        String pass = request.getParameter("pass");

        if(email != null){
            try{
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/jdbc?user=root&password=sasi");
                PreparedStatement pre = con.prepareStatement("select * from login where email=?");
                pre.setString(1, email);
                
                ResultSet rs = pre.executeQuery();
                
                if(rs.next()){
                    out.print("<div class='alert warning'>Email already in use! <a href='adminLogin.jsp'>Login here</a>.</div>");
                } else {
                    PreparedStatement insertPre = con.prepareStatement("insert into login (email, pass) values(?, ?)");
                    insertPre.setString(1, email);
                    insertPre.setString(2, pass);
                    
                    int rows = insertPre.executeUpdate();
                    if(rows > 0){
                        out.print("<script>alert('Admin Created Successfully'); window.location.href='homePage.jsp';</script>");
                    } else {
                        out.print("<div class='alert error'>Registration failed. Please try again.</div>");
                    }
                }
                con.close();
            } catch(Exception e) {
                out.println("<div class='alert error'>Error: " + e.getMessage() + "</div>");
            }
        }
        %>
    </div>
</div>
</body>
</html>