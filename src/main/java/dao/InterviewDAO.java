package dao;

import model.Interview;
import util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class InterviewDAO {

    // Save a new interview
    public boolean saveInterview(Interview interview) {
        String sql = "INSERT INTO Interview (applicationId, companyId, userId, jobId, interviewer, location, mode, scheduledAt, durationMinutes, notes, status) " +
                "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, interview.getApplicationId());
            stmt.setInt(2, interview.getCompanyId());
            stmt.setInt(3, interview.getUserId());
            stmt.setInt(4, interview.getJobId());
            stmt.setString(5, interview.getInterviewer());
            stmt.setString(6, interview.getLocation());
            stmt.setString(7, interview.getMode());
            stmt.setTimestamp(8, Timestamp.valueOf(interview.getScheduledAt()));
            stmt.setInt(9, interview.getDurationMinutes());
            stmt.setString(10, interview.getNotes());
            stmt.setString(11, interview.getStatus());
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // Update an existing interview
    public boolean updateInterview(Interview interview) {
        String sql = "UPDATE Interview SET interviewer = ?, location = ?, mode = ?, scheduledAt = ?, durationMinutes = ?, notes = ?, status = ?, updatedAt = GETDATE() " +
                "WHERE interviewId = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, interview.getInterviewer());
            stmt.setString(2, interview.getLocation());
            stmt.setString(3, interview.getMode());
            stmt.setTimestamp(4, Timestamp.valueOf(interview.getScheduledAt()));
            stmt.setInt(5, interview.getDurationMinutes());
            stmt.setString(6, interview.getNotes());
            stmt.setString(7, interview.getStatus());
            stmt.setInt(8, interview.getInterviewId());
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // Get interview by ID
    public Interview getInterviewById(int interviewId) {
        String sql = "SELECT * FROM Interview WHERE interviewId = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, interviewId);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                Interview interview = new Interview();
                interview.setInterviewId(rs.getInt("interviewId"));
                interview.setApplicationId(rs.getInt("applicationId"));
                interview.setCompanyId(rs.getInt("companyId"));
                interview.setUserId(rs.getInt("userId"));
                interview.setJobId(rs.getInt("jobId"));
                interview.setInterviewer(rs.getString("interviewer"));
                interview.setLocation(rs.getString("location"));
                interview.setMode(rs.getString("mode"));
                interview.setScheduledAt(rs.getTimestamp("scheduledAt").toLocalDateTime());
                interview.setDurationMinutes(rs.getInt("durationMinutes"));
                interview.setNotes(rs.getString("notes"));
                interview.setStatus(rs.getString("status"));
                interview.setCreatedAt(rs.getTimestamp("createdAt").toLocalDateTime());
                interview.setUpdatedAt(rs.getTimestamp("updatedAt").toLocalDateTime());
                return interview;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    // Get interviews by company ID
    public List<Interview> getInterviewsByCompanyId(int companyId) {
        List<Interview> interviews = new ArrayList<>();
        String sql = "SELECT * FROM Interview WHERE companyId = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, companyId);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                Interview interview = new Interview();
                interview.setInterviewId(rs.getInt("interviewId"));
                interview.setApplicationId(rs.getInt("applicationId"));
                interview.setCompanyId(rs.getInt("companyId"));
                interview.setUserId(rs.getInt("userId"));
                interview.setJobId(rs.getInt("jobId"));
                interview.setInterviewer(rs.getString("interviewer"));
                interview.setLocation(rs.getString("location"));
                interview.setMode(rs.getString("mode"));
                interview.setScheduledAt(rs.getTimestamp("scheduledAt").toLocalDateTime());
                interview.setDurationMinutes(rs.getInt("durationMinutes"));
                interview.setNotes(rs.getString("notes"));
                interview.setStatus(rs.getString("status"));
                interview.setCreatedAt(rs.getTimestamp("createdAt").toLocalDateTime());
                interview.setUpdatedAt(rs.getTimestamp("updatedAt").toLocalDateTime());
                interviews.add(interview);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return interviews;
    }

    // Delete an interview
    public boolean deleteInterview(int interviewId) {
        String sql = "DELETE FROM Interview WHERE interviewId = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, interviewId);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}