<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.profile.bean.ProfileBean" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Profile Saved</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 20px;
        }
        
        .container {
            max-width: 700px;
            margin: 0 auto;
            background: white;
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.3);
        }
        
        .success-icon {
            text-align: center;
            font-size: 60px;
            margin-bottom: 20px;
        }
        
        h1 {
            color: #667eea;
            text-align: center;
            margin-bottom: 30px;
        }
        
        .profile-card {
            background: #f8f9fa;
            padding: 25px;
            border-radius: 10px;
            margin-bottom: 25px;
        }
        
        .profile-row {
            display: flex;
            padding: 12px 0;
            border-bottom: 1px solid #e0e0e0;
        }
        
        .profile-row:last-child {
            border-bottom: none;
        }
        
        .profile-label {
            font-weight: 600;
            color: #555;
            width: 150px;
            flex-shrink: 0;
        }
        
        .profile-value {
            color: #333;
            flex-grow: 1;
        }
        
        .btn-container {
            display: flex;
            gap: 10px;
            justify-content: center;
        }
        
        button, a.button {
            padding: 12px 30px;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
            transition: transform 0.2s;
        }
        
        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        
        .btn-secondary {
            background: #6c757d;
            color: white;
        }
        
        button:hover, a.button:hover {
            transform: translateY(-2px);
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="success-icon">✅</div>
        <h1>Profile Saved Successfully!</h1>
        
        <%
            ProfileBean profile = (ProfileBean) request.getAttribute("profile");
            if (profile != null) {
        %>
        
        <div class="profile-card">
            <div class="profile-row">
                <div class="profile-label">Student ID:</div>
                <div class="profile-value"><%= profile.getStudentId() %></div>
            </div>
            <div class="profile-row">
                <div class="profile-label">Name:</div>
                <div class="profile-value"><%= profile.getName() %></div>
            </div>
            <div class="profile-row">
                <div class="profile-label">Email:</div>
                <div class="profile-value"><%= profile.getEmail() %></div>
            </div>
            <div class="profile-row">
                <div class="profile-label">Phone:</div>
                <div class="profile-value"><%= profile.getPhone() != null ? profile.getPhone() : "N/A" %></div>
            </div>
            <div class="profile-row">
                <div class="profile-label">Programme:</div>
                <div class="profile-value"><%= profile.getProgramme() %></div>
            </div>
            <div class="profile-row">
                <div class="profile-label">Hobbies:</div>
                <div class="profile-value"><%= profile.getHobby() != null ? profile.getHobby() : "N/A" %></div>
            </div>
            <div class="profile-row">
                <div class="profile-label">Address:</div>
                <div class="profile-value"><%= profile.getAddress() != null ? profile.getAddress() : "N/A" %></div>
            </div>
        </div>
        
        <% } %>
        
        <div class="btn-container">
            <a href="ProfileServlet?action=list" class="button btn-primary">View All Profiles</a>
            <a href="index.html" class="button btn-secondary">Add Another Profile</a>
        </div>
    </div>
</body>
</html>