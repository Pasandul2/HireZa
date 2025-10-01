package dao;

import model.Recruiter;
import util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class RecruiterDAO {

    public boolean saveRecruiter(Recruiter recruiter) {
        String sql = "INSERT INTO Recruiter (userId, companyId, position, bio, profileCompleted) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, recruiter.getUserId());
            stmt.setInt(2, recruiter.getCompanyId());
            stmt.setString(3, recruiter.getPosition());
            stmt.setString(4, recruiter.getBio());
            stmt.setBoolean(5, recruiter.isProfileCompleted());
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean updateRecruiter(Recruiter recruiter) {
        String sql = "UPDATE Recruiter SET position = ?, bio = ?, profileCompleted = ?, updatedAt = GETDATE() WHERE userId = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, recruiter.getPosition());
            stmt.setString(2, recruiter.getBio());
            stmt.setBoolean(3, recruiter.isProfileCompleted());
            stmt.setInt(4, recruiter.getUserId());
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public Recruiter getRecruiterByUserId(int userId) {
        String sql = "SELECT * FROM Recruiter WHERE userId = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, userId);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                Recruiter recruiter = new Recruiter();
                recruiter.setRecruiterId(rs.getInt("recruiterId"));
                recruiter.setUserId(rs.getInt("userId"));
                recruiter.setCompanyId(rs.getInt("companyId"));
                recruiter.setPosition(rs.getString("position"));
                recruiter.setBio(rs.getString("bio"));
                recruiter.setProfileCompleted(rs.getBoolean("profileCompleted"));
                return recruiter;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<Recruiter> getRecruitersByCompanyId(int companyId) {
        List<Recruiter> recruiters = new ArrayList<>();
        String sql = "SELECT * FROM Recruiter WHERE companyId = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, companyId);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                Recruiter recruiter = new Recruiter();
                recruiter.setRecruiterId(rs.getInt("recruiterId"));
                recruiter.setUserId(rs.getInt("userId"));
                recruiter.setCompanyId(rs.getInt("companyId"));
                recruiter.setPosition(rs.getString("position"));
                recruiter.setBio(rs.getString("bio"));
                recruiter.setProfileCompleted(rs.getBoolean("profileCompleted"));
                recruiters.add(recruiter);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return recruiters;
    }

    public boolean isRecruiterProfileCompleted(int userId) {
        String sql = "SELECT profileCompleted FROM Recruiter WHERE userId = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, userId);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return rs.getBoolean("profileCompleted");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public static int getRecruitersCount() {
        String sql = "SELECT COUNT(*) FROM Users WHERE role = 'Recruiter'";
        int count = 0;

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            if (rs.next()) {
                count = rs.getInt(1);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return count;
    }

    // Add to RecruiterDAO.java
    public Recruiter getRecruiterById(int recruiterId) {
        String sql = "SELECT * FROM Recruiter WHERE recruiterId = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, recruiterId);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                Recruiter recruiter = new Recruiter();
                recruiter.setRecruiterId(rs.getInt("recruiterId"));
                recruiter.setUserId(rs.getInt("userId"));
                recruiter.setCompanyId(rs.getInt("companyId"));
                recruiter.setPosition(rs.getString("position"));
                recruiter.setBio(rs.getString("bio"));
                recruiter.setProfileCompleted(rs.getBoolean("profileCompleted"));
                return recruiter;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
}