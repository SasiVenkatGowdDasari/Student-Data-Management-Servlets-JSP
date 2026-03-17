<%@page import="com.sun.net.httpserver.Request" import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.DriverManager"%>
<%@ page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Login</title>
<link href="studentLogin.css" rel="stylesheet">
</head>
<body>
<div class="login-card">
    <h1>Student Login</h1>
    
<form method="post">
    <div class="form-group">
        <label>Email Address</label>
        <input type="email" required name="email" placeholder="student@university.edu">
    </div>
    
    <div class="form-group">
        <label>Password</label>
        <input type="password" required name="pass" placeholder="••••••••">
    </div>

    <div class="form-footer-actions">
        <a href="studentRegistration.jsp">Create an account</a>
    </div>

    <button type="submit">Login</button>
</form>

<div class="footer-links">
    <a href="adminLogin.jsp">Go to Admin Portal</a>
</div>

    <%-- Java logic starts here --%>
    <%
    String email=request.getParameter("email");
    String pass=request.getParameter("pass");
    if(email!=null){
        try{
            Class.forName("com.mysql.cj.jdbc.Driver");
            String url="jdbc:mysql://localhost:3306/jdbc?user=root&password=sasi";
            Connection con = DriverManager.getConnection(url);
            String query="select * from student_details where email=? and password=?";
            PreparedStatement pre=con.prepareStatement(query);
            pre.setString(1,email);
            pre.setString(2, pass);
            
            ResultSet rs=pre.executeQuery();
            
            if(rs.next()){
                RequestDispatcher req= request.getRequestDispatcher("studentHomePage.jsp");
                request.setAttribute("student_email",email);
                req.forward(request, response);
            }else{
                out.println("<div class='error-msg'>Invalid credentials!</div>");
            }
            rs.close(); pre.close(); con.close();
        }catch(Exception e){
            out.println("<div class='error-msg'>Error: " + e.getMessage() + "</div>");
        }
    }
    %>
</div>
</body>
</html>