package com.profile.dao;

import com.profile.bean.ProfileBean;
import com.profile.util.DatabaseConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ProfileDAO {
    
    // Insert profile
    public boolean insertProfile(ProfileBean profile) {
        String sql = "INSERT INTO profile (student_id, name, email, phone, programme, hobby, address) VALUES (?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, profile.getStudentId());
            pstmt.setString(2, profile.getName());
            pstmt.setString(3, profile.getEmail());
            pstmt.setString(4, profile.getPhone());
            pstmt.setString(5, profile.getProgramme());
            pstmt.setString(6, profile.getHobby());
            pstmt.setString(7, profile.getAddress());
            
            int rowsAffected = pstmt.executeUpdate();
            return rowsAffected > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Get all profiles
    public List<ProfileBean> getAllProfiles() {
        List<ProfileBean> profiles = new ArrayList<>();
        String sql = "SELECT * FROM profile ORDER BY created_at DESC";
        
        try (Connection conn = DatabaseConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                ProfileBean profile = extractProfileFromResultSet(rs);
                profiles.add(profile);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return profiles;
    }
    
    // Get profile by ID
    public ProfileBean getProfileById(int id) {
        String sql = "SELECT * FROM profile WHERE id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, id);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return extractProfileFromResultSet(rs);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return null;
    }
    
    // Search profiles by name or student ID
    public List<ProfileBean> searchProfiles(String keyword) {
        List<ProfileBean> profiles = new ArrayList<>();
        String sql = "SELECT * FROM profile WHERE name LIKE ? OR student_id LIKE ? ORDER BY name";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            String searchPattern = "%" + keyword + "%";
            pstmt.setString(1, searchPattern);
            pstmt.setString(2, searchPattern);
            
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                ProfileBean profile = extractProfileFromResultSet(rs);
                profiles.add(profile);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return profiles;
    }
    
    // Update profile
    public boolean updateProfile(ProfileBean profile) {
        String sql = "UPDATE profile SET student_id=?, name=?, email=?, phone=?, programme=?, hobby=?, address=? WHERE id=?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, profile.getStudentId());
            pstmt.setString(2, profile.getName());
            pstmt.setString(3, profile.getEmail());
            pstmt.setString(4, profile.getPhone());
            pstmt.setString(5, profile.getProgramme());
            pstmt.setString(6, profile.getHobby());
            pstmt.setString(7, profile.getAddress());
            pstmt.setInt(8, profile.getId());
            
            int rowsAffected = pstmt.executeUpdate();
            return rowsAffected > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Delete profile
    public boolean deleteProfile(int id) {
        String sql = "DELETE FROM profile WHERE id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, id);
            int rowsAffected = pstmt.executeUpdate();
            return rowsAffected > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Filter profiles by programme
    public List<ProfileBean> filterByProgramme(String programme) {
        List<ProfileBean> profiles = new ArrayList<>();
        String sql = "SELECT * FROM profile WHERE programme = ? ORDER BY name";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, programme);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                ProfileBean profile = extractProfileFromResultSet(rs);
                profiles.add(profile);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return profiles;
    }
    
    // Helper method to extract ProfileBean from ResultSet
    private ProfileBean extractProfileFromResultSet(ResultSet rs) throws SQLException {
        ProfileBean profile = new ProfileBean();
        profile.setId(rs.getInt("id"));
        profile.setStudentId(rs.getString("student_id"));
        profile.setName(rs.getString("name"));
        profile.setEmail(rs.getString("email"));
        profile.setPhone(rs.getString("phone"));
        profile.setProgramme(rs.getString("programme"));
        profile.setHobby(rs.getString("hobby"));
        profile.setAddress(rs.getString("address"));
        profile.setCreatedAt(rs.getTimestamp("created_at"));
        profile.setUpdatedAt(rs.getTimestamp("updated_at"));
        return profile;
    }
}