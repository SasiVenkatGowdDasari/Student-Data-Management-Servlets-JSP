<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.Date"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Registration Page</title>
<link rel="stylesheet" href="studentRegistration.css">
</head>
<body>
<div class="form-container">
    <h1>Student Registration</h1>
    <form action="studentRegistration.jsp" method="post">
        <div class="grid-form">
            <div class="form-group">
                <label>Full Name</label>
                <input type="text" name="name" required placeholder="John Doe">
            </div>

            <div class="form-group">
                <label>Email Address</label>
                <input type="email" name="email" required placeholder="john@example.com">
            </div>

            <div class="form-group">
                <label>Mobile Number</label>
                <input type="tel" name="mobile" required placeholder="1234567890">
            </div>

            <div class="form-group">
                <label>Date of Birth</label>
                <input type="date" name="dob" required>
            </div>

            <div class="form-group">
                <label>Gender</label>
                <div class="radio-group">
                    <input type="radio" name="gender" value="Male" id="m"> <label for="m">Male</label>
                    <input type="radio" name="gender" value="Female" id="f"> <label for="f">Female</label>	
                </div>
            </div>

            <div class="form-group">
                <label>Course</label>
                <select name="course" required>
                    <option value="">Select Course</option>
                    <option value="B.Tech">B.Tech</option>
                    <option value="M.Tech">M.Tech</option>
                    <option value="BCA">BCA</option>
                    <option value="MBA">MBA</option>
                </select>
            </div>

            <div class="form-group">
                <label>Department</label>
                <input type="text" name="department" required placeholder="e.g. Computer Science">
            </div>

            <div class="form-group">
                <label>Set Password</label>
                <input type="password" name="password" required placeholder="••••••••">
            </div>

            <div class="form-group full-width">
                <label>Hobbies (Comma separated)</label>
                <input type="text" name="hobbies" placeholder="Coding, Reading, Sports">
            </div>

            <div class="form-group full-width">
                <label>Permanent Address</label>
                <textarea name="address" rows="3" required placeholder="Enter street, city, state..."></textarea>
            </div>

            <button type="submit" class="full-width">Register Student</button>
        </div>
        <%
        String email=request.getParameter("email");
        
        if(email!=null){
        	try{
		        String name=request.getParameter("name");
		        String password=request.getParameter("password");
		        String mobile=request.getParameter("mobile");
		        String dobStr = request.getParameter("dob");
		        String gender=request.getParameter("gender");
		        String course=request.getParameter("course");
		        String department=request.getParameter("department");
		        String hobbies=request.getParameter("hobbies");
		        String address=request.getParameter("address");
		        
		        
		        if(dobStr == null || dobStr.trim().isEmpty()){
	                out.println("<div class='alert error'>Please provide a valid Date of Birth.</div>");
	            } else {
	            	Date dob = Date.valueOf(dobStr);
	        		Class.forName("com.mysql.cj.jdbc.Driver");
	        		Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/jdbc?user=root&password=sasi");
	        		PreparedStatement pre = con.prepareStatement("select * from student_details where email=?");
	        		pre.setString(1,email);
	        		
	        		ResultSet rs=pre.executeQuery();
	        		String userRole = (String)session.getAttribute("role");
	        		
	        		if(rs.next()){
	        			//out.println("Email already in use! please use new email or try to login with already existing email ");
	        					if(userRole.equals("admin")){
	        						out.println("<div class='alert warning'>Email already in use! Please use a new email.</div>");
	        					}
	        					else{
	        						out.println("<div class='alert warning'>Email already in use! Please use a new email or <a href='studentLogin.jsp'>Login here</a>.</div>");
	        					}
	        		}else{
	        			PreparedStatement preIn=con.prepareStatement("Insert into student_details (name ,email ,mobile,dob ,gender ,course,department,hobbies,address,password) values(?,?,?,?,?,?,?,?,?,?)");
	        			preIn.setString(1,name);
	        			preIn.setString(2,email);
	        			preIn.setString(3,mobile);
	        			preIn.setDate(4, dob);
	        			preIn.setString(5,gender);
	        			preIn.setString(6,course);
	        			preIn.setString(7,department);
	        			preIn.setString(8,hobbies);
	        			preIn.setString(9,address);
	        			preIn.setString(10,password);
	        			
	        			int result=preIn.executeUpdate();
	        			if(result>0){
	        		        
	        		        if("admin".equals(userRole)) {
	        		            out.println("<script>");
	        		            out.println("alert('Student Created Successfully!');");
	        		            out.println("window.location.href='homePage.jsp';");
	        		            out.println("</script>");
	                            //out.println("<script>alert('Student Created Successfully!'); window.location.href='adminDashboard.jsp';</script>");
	        		        } else {
	                            // out.println("<div class='alert success'>Registration Successful! <a href='studentLogin.jsp'>Click here to Login</a></div>");
	        		            out.println("<div class='alert success'>");
	        		            out.println("Registration Successful! <a href='studentLogin.jsp'>Click here to Login</a>");
	        		            out.println("</div>");
	        		            }
	        		        }
	        			}
	        		con.close();
	        		}
		        }
        	catch(Exception e) {
        		out.println("<div class='alert error'>Error: " + e.getMessage() + "</div>");
        		}
        	}
        
        %>
    </form>
</div>
</body>
</html>