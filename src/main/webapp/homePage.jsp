<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>
<link rel="stylesheet" href="homePage.css">
</head>
<body>
<div class="header">
    <h1>Management Control Panel</h1>
</div>

<div class="dashboard-grid">
    <a href="adminCreation.jsp" class="nav-card">
        <div class="icon">👤</div>
        <span>Admin Registration</span>
        <small>Register new administrative users</small>
    </a>

    <a href="studentRegistration.jsp" class="nav-card">
        <div class="icon">➕</div>
        <span>Student Registration</span>
        <small>Enroll a new student to database</small>
    </a>
    <a href="studentDelete.jsp" class="nav-card delete-action">
        <div class="icon">🗑️</div>
        <span>Delete Student </span>
        <small>Permanently remove a student record By Id</small>
    </a>
    
    <a href="studentUpdate.jsp" class="nav-card">
        <div class="icon">📝</div>
        <span>Student Update</span>
        <small>Modify existing student records</small>
    </a>

    <a href="selectById.jsp" class="nav-card">
        <div class="icon">🔍</div>
        <span>Search Student</span>
        <small>Find records by ID</small>
    </a>

    <a href="displayAll.jsp" class="nav-card">
        <div class="icon">📋</div>
        <span>Display All</span>
        <small>View full list of enrolled students</small>
    </a>
</div>
</body>
</html>