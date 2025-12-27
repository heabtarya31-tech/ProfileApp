<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.profile.bean.ProfileBean" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Profile</title>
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
            max-width: 600px;
            margin: 0 auto;
            background: white;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.3);
        }
        
        h1 {
            color: #667eea;
            text-align: center;
            margin-bottom: 30px;
        }
        
        .form-group {
            margin-bottom: 20px;
        }
        
        label {
            display: block;
            margin-bottom: 5px;
            color: #333;
            font-weight: 500;
        }
        
        input, textarea, select {
            width: 100%;
            padding: 12px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 14px;
            transition: border-color 0.3s;
        }
        
        input:focus, textarea:focus, select:focus {
            outline: none;
            border-color: #667eea;
        }
        
        textarea {
            resize: vertical;
            min-height: 80px;
        }
        
        .btn-container {
            display: flex;
            gap: 10px;
            margin-top: 25px;
        }
        
        button {
            flex: 1;
            padding: 12px;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: transform 0.2s;
        }
        
        .btn-update {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        
        .btn-cancel {
            background: #6c757d;
            color: white;
        }
        
        button:hover {
            transform: translateY(-2px);
        }
        
        .required {
            color: red;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>✏️ Edit Profile</h1>
        
        <%
            ProfileBean profile = (ProfileBean) request.getAttribute("profile");
            if (profile != null) {
        %>
        
        <form action="ProfileServlet" method="post">
            <input type="hidden" name="action" value="update">
            <input type="hidden" name="id" value="<%= profile.getId() %>">
            
            <div class="form-group">
                <label>Student ID <span class="required">*</span></label>
                <input type="text" name="studentId" value="<%= profile.getStudentId() %>" required>
            </div>
            
            <div class="form-group">
                <label>Full Name <span class="required">*</span></label>
                <input type="text" name="name" value="<%= profile.getName() %>" required>
            </div>
            
            <div class="form-group">
                <label>Email <span class="required">*</span></label>
                <input type="email" name="email" value="<%= profile.getEmail() %>" required>
            </div>
            
            <div class="form-group">
                <label>Phone Number</label>
                <input type="tel" name="phone" value="<%= profile.getPhone() != null ? profile.getPhone() : "" %>">
            </div>
            
            <div class="form-group">
                <label>Programme <span class="required">*</span></label>
                <select name="programme" required>
                    <option value="">-- Select Programme --</option>
                    <option value="Computer Science" <%= "Computer Science".equals(profile.getProgramme()) ? "selected" : "" %>>Computer Science</option>
                    <option value="Information Technology" <%= "Information Technology".equals(profile.getProgramme()) ? "selected" : "" %>>Information Technology</option>
                    <option value="Software Engineering" <%= "Software Engineering".equals(profile.getProgramme()) ? "selected" : "" %>>Software Engineering</option>
                    <option value="Data Science" <%= "Data Science".equals(profile.getProgramme()) ? "selected" : "" %>>Data Science</option>
                    <option value="Cybersecurity" <%= "Cybersecurity".equals(profile.getProgramme()) ? "selected" : "" %>>Cybersecurity</option>
                    <option value="Artificial Intelligence" <%= "Artificial Intelligence".equals(profile.getProgramme()) ? "selected" : "" %>>Artificial Intelligence</option>
                </select>
            </div>
            
            <div class="form-group">
                <label>Hobbies</label>
                <input type="text" name="hobby" value="<%= profile.getHobby() != null ? profile.getHobby() : "" %>">
            </div>
            
            <div class="form-group">
                <label>Address</label>
                <textarea name="address"><%= profile.getAddress() != null ? profile.getAddress() : "" %></textarea>
            </div>
            
            <div class="btn-container">
                <button type="submit" class="btn-update">Update Profile</button>
                <button type="button" class="btn-cancel" onclick="window.location.href='ProfileServlet?action=list'">Cancel</button>
            </div>
        </form>
        
        <% } else { %>
            <p style="text-align: center; color: #dc3545;">Profile not found!</p>
            <div style="text-align: center; margin-top: 20px;">
                <button onclick="window.location.href='ProfileServlet?action=list'" class="btn-cancel">Back to List</button>
            </div>
        <% } %>
    </div>
</body>
</html>