package dao;

import model.RecruiterActivityLog;
import util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class RecruiterActivityDAO {

    public List<RecruiterActivityLog> getActivitiesByCompanyId(int companyId) {
        List<RecruiterActivityLog> activities = new ArrayList<>();
        String sql = "SELECT ral.* FROM RecruiterActivityLog ral " +
                "JOIN Recruiter r ON ral.recruiterId = r.recruiterId " +
                "WHERE r.companyId = ? ORDER BY ral.actionDate DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, companyId);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                RecruiterActivityLog activity = new RecruiterActivityLog();
                activity.setLogId(rs.getInt("logId"));
                activity.setRecruiterId(rs.getInt("recruiterId"));
                activity.setApplicationId(rs.getInt("applicationId"));
                activity.setAction(rs.getString("action"));
                activity.setActionDate(rs.getTimestamp("actionDate"));
                activities.add(activity);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return activities;
    }
}