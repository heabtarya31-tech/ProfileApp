package com.profile.servlet;

import com.profile.bean.ProfileBean;
import com.profile.dao.ProfileDAO;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/ProfileServlet")
public class ProfileServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private ProfileDAO profileDAO;
    
    public void init() {
        profileDAO = new ProfileDAO();
    }
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String action = request.getParameter("action");
        
        if (action == null) {
            action = "list";
        }
        
        switch (action) {
            case "list":
                listProfiles(request, response);
                break;
            case "search":
                searchProfiles(request, response);
                break;
            case "edit":
                showEditForm(request, response);
                break;
            case "delete":
                deleteProfile(request, response);
                break;
            case "filter":
                filterProfiles(request, response);
                break;
            default:
                listProfiles(request, response);
                break;
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String action = request.getParameter("action");
        
        if (action == null) {
            action = "insert";
        }
        
        switch (action) {
            case "insert":
                insertProfile(request, response);
                break;
            case "update":
                updateProfile(request, response);
                break;
            default:
                insertProfile(request, response);
                break;
        }
    }
    
    // Insert new profile
    private void insertProfile(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String studentId = request.getParameter("studentId");
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String programme = request.getParameter("programme");
        String hobby = request.getParameter("hobby");
        String address = request.getParameter("address");
        
        ProfileBean profile = new ProfileBean(studentId, name, email, phone, programme, hobby, address);
        
        boolean success = profileDAO.insertProfile(profile);
        
        if (success) {
            request.setAttribute("profile", profile);
            request.setAttribute("message", "Profile saved successfully!");
            request.getRequestDispatcher("profile.jsp").forward(request, response);
        } else {
            request.setAttribute("error", "Failed to save profile. Student ID may already exist.");
            request.getRequestDispatcher("index.html").forward(request, response);
        }
    }
    
    // List all profiles
    private void listProfiles(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        List<ProfileBean> profiles = profileDAO.getAllProfiles();
        request.setAttribute("profiles", profiles);
        request.getRequestDispatcher("viewProfiles.jsp").forward(request, response);
    }
    
    // Search profiles
    private void searchProfiles(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String keyword = request.getParameter("keyword");
        List<ProfileBean> profiles = profileDAO.searchProfiles(keyword);
        request.setAttribute("profiles", profiles);
        request.setAttribute("keyword", keyword);
        request.getRequestDispatcher("viewProfiles.jsp").forward(request, response);
    }
    
    // Show edit form
    private void showEditForm(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        ProfileBean profile = profileDAO.getProfileById(id);
        request.setAttribute("profile", profile);
        request.getRequestDispatcher("editProfile.jsp").forward(request, response);
    }
    
    // Update profile
    private void updateProfile(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        String studentId = request.getParameter("studentId");
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String programme = request.getParameter("programme");
        String hobby = request.getParameter("hobby");
        String address = request.getParameter("address");
        
        ProfileBean profile = new ProfileBean(studentId, name, email, phone, programme, hobby, address);
        profile.setId(id);
        
        boolean success = profileDAO.updateProfile(profile);
        
        if (success) {
            response.sendRedirect("ProfileServlet?action=list");
        } else {
            request.setAttribute("error", "Failed to update profile.");
            request.setAttribute("profile", profile);
            request.getRequestDispatcher("editProfile.jsp").forward(request, response);
        }
    }
    
    // Delete profile
    private void deleteProfile(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        profileDAO.deleteProfile(id);
        response.sendRedirect("ProfileServlet?action=list");
    }
    
    // Filter profiles by programme
    private void filterProfiles(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String programme = request.getParameter("programme");
        List<ProfileBean> profiles = profileDAO.filterByProgramme(programme);
        request.setAttribute("profiles", profiles);
        request.setAttribute("filterProgramme", programme);
        request.getRequestDispatcher("viewProfiles.jsp").forward(request, response);
    }
}