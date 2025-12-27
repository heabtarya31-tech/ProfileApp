<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.profile.bean.ProfileBean, java.util.List" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>All Profiles</title>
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
            max-width: 1200px;
            margin: 0 auto;
            background: white;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.3);
        }
        
        h1 {
            color: #667eea;
            margin-bottom: 30px;
            text-align: center;
        }
        
        .controls {
            display: flex;
            gap: 15px;
            margin-bottom: 25px;
            flex-wrap: wrap;
        }
        
        .search-box {
            flex: 1;
            min-width: 250px;
        }
        
        .search-box input {
            width: 100%;
            padding: 10px 15px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 14px;
        }
        
        .filter-box select {
            padding: 10px 15px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 14px;
        }
        
        button, .btn {
            padding: 10px 20px;
            border: none;
            border-radius: 8px;
            font-size: 14px;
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
        
        .btn-success {
            background: #28a745;
            color: white;
        }
        
        .btn-danger {
            background: #dc3545;
            color: white;
        }
        
        .btn-secondary {
            background: #6c757d;
            color: white;
        }
        
        button:hover, .btn:hover {
            transform: translateY(-2px);
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        
        th, td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid #e0e0e0;
        }
        
        th {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            font-weight: 600;
        }
        
        tr:hover {
            background: #f8f9fa;
        }
        
        .actions {
            display: flex;
            gap: 8px;
        }
        
        .no-data {
            text-align: center;
            padding: 40px;
            color: #666;
            font-size: 18px;
        }
        
        .info-text {
            color: #666;
            margin-bottom: 15px;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>📋 Student Profiles</h1>
        
        <div class="controls">
            <div class="search-box">
                <form action="ProfileServlet" method="get" style="display: flex; gap: 10px;">
                    <input type="hidden" name="action" value="search">
                    <input type="text" name="keyword" placeholder="Search by name or student ID..." 
                           value="<%= request.getAttribute("keyword") != null ? request.getAttribute("keyword") : "" %>">
                    <button type="submit" class="btn-primary">Search</button>
                </form>
            </div>
            
            <div class="filter-box">
                <form action="ProfileServlet" method="get" style="display: flex; gap: 10px;">
                    <input type="hidden" name="action" value="filter">
                    <select name="programme" onchange="this.form.submit()">
                        <option value="">Filter by Programme</option>
                        <option value="Computer Science">Computer Science</option>
                        <option value="Information Technology">Information Technology</option>
                        <option value="Software Engineering">Software Engineering</option>
                        <option value="Data Science">Data Science</option>
                        <option value="Cybersecurity">Cybersecurity</option>
                        <option value="Artificial Intelligence">Artificial Intelligence</option>
                    </select>
                </form>
            </div>
            
            <a href="ProfileServlet?action=list" class="btn btn-secondary">Reset</a>
            <a href="index.html" class="btn btn-success">+ Add New</a>
        </div>
        
        <%
            String keyword = (String) request.getAttribute("keyword");
            String filterProgramme = (String) request.getAttribute("filterProgramme");
            if (keyword != null && !keyword.isEmpty()) {
        %>
            <p class="info-text">Search results for: <strong><%= keyword %></strong></p>
        <% } else if (filterProgramme != null && !filterProgramme.isEmpty()) { %>
            <p class="info-text">Filtered by programme: <strong><%= filterProgramme %></strong></p>
        <% } %>
        
        <%
            List<ProfileBean> profiles = (List<ProfileBean>) request.getAttribute("profiles");
            if (profiles != null && !profiles.isEmpty()) {
        %>
        
        <table>
            <thead>
                <tr>
                    <th>Student ID</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Programme</th>
                    <th>Phone</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <% for (ProfileBean profile : profiles) { %>
                <tr>
                    <td><%= profile.getStudentId() %></td>
                    <td><%= profile.getName() %></td>
                    <td><%= profile.getEmail() %></td>
                    <td><%= profile.getProgramme() %></td>
                    <td><%= profile.getPhone() != null ? profile.getPhone() : "N/A" %></td>
                    <td>
                        <div class="actions">
                            <a href="ProfileServlet?action=edit&id=<%= profile.getId() %>" 
                               class="btn btn-primary" style="font-size: 12px; padding: 6px 12px;">Edit</a>
                            <a href="ProfileServlet?action=delete&id=<%= profile.getId() %>" 
                               class="btn btn-danger" style="font-size: 12px; padding: 6px 12px;"
                               onclick="return confirm('Are you sure you want to delete this profile?')">Delete</a>
                        </div>
                    </td>
                </tr>
                <% } %>
            </tbody>
        </table>
        
        <% } else { %>
            <div class="no-data">
                <p>📭 No profiles found.</p>
                <p style="margin-top: 10px;"><a href="index.html" class="btn btn-primary">Add Your First Profile</a></p>
            </div>
        <% } %>
    </div>
</body>
</html>