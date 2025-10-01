package dao;

import util.DBConnection;
import model.JobApplication;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class JobApplicationDAO {

    // Existing insert method (unchanged)
    public boolean insert(int jobId, int seekerId, String fullName, String email,
                          String phone, String coverLetter, String resumeFile) {
        String sql = "INSERT INTO JobApplications (jobId, seekerId, fullName, email, phone, coverLetter, resumeFile) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, jobId);
            ps.setInt(2, seekerId);
            ps.setString(3, fullName);
            ps.setString(4, email);
            ps.setString(5, phone);
            ps.setString(6, coverLetter);
            ps.setString(7, resumeFile);

            int rows = ps.executeUpdate();
            return rows > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // Fetch applied jobs for a seeker (unchanged)
    public List<JobApplication> getApplicationsBySeeker(int seekerId) {
        List<JobApplication> applications = new ArrayList<>();
        String sql = "SELECT a.applicationId, a.jobId, p.jobTitle, a.seekerId, a.fullName, a.email, a.phone, " +
                "a.coverLetter, a.resumeFile, a.appliedAt, a.status, a.recruiterId " +
                "FROM JobApplications a " +
                "JOIN Posts p ON a.jobId = p.jobID " +
                "WHERE a.seekerId = ? " +
                "ORDER BY a.appliedAt DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, seekerId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                JobApplication app = new JobApplication();
                app.setApplicationId(rs.getInt("applicationId"));
                app.setJobId(rs.getInt("jobId"));
                app.setSeekerId(rs.getInt("seekerId"));
                app.setRecruiterId(rs.getInt("recruiterId"));
                app.setJobTitle(rs.getString("jobTitle"));
                app.setFullName(rs.getString("fullName"));
                app.setEmail(rs.getString("email"));
                app.setPhone(rs.getString("phone"));
                app.setCoverLetter(rs.getString("coverLetter"));
                app.setResumeFile(rs.getString("resumeFile"));
                app.setAppliedAt(rs.getTimestamp("appliedAt"));
                app.setStatus(rs.getString("status"));
                applications.add(app);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return applications;
    }

    // Fetch applications by job ID (unchanged)
    public List<JobApplication> getApplicationsByJobId(int jobId) {
        List<JobApplication> applications = new ArrayList<>();
        String sql = "SELECT a.applicationId, a.jobId, p.JobTitle, a.seekerId, a.fullName, a.email, a.phone, " +
                "a.coverLetter, a.resumeFile, a.appliedAt, a.status, a.recruiterId " +
                "FROM JobApplications a " +
                "JOIN Posts p ON a.jobId = p.JobID " +
                "WHERE a.jobId = ? " +
                "ORDER BY a.appliedAt DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, jobId);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                JobApplication app = new JobApplication();
                app.setApplicationId(rs.getInt("applicationId"));
                app.setJobId(rs.getInt("jobId"));
                app.setSeekerId(rs.getInt("seekerId"));
                app.setRecruiterId(rs.getInt("recruiterId"));
                app.setJobTitle(rs.getString("JobTitle"));
                app.setFullName(rs.getString("fullName"));
                app.setEmail(rs.getString("email"));
                app.setPhone(rs.getString("phone"));
                app.setCoverLetter(rs.getString("coverLetter"));
                app.setResumeFile(rs.getString("resumeFile"));
                app.setAppliedAt(rs.getTimestamp("appliedAt"));
                app.setStatus(rs.getString("status"));
                applications.add(app);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return applications;
    }

    // Existing updateApplicationStatus method (unchanged)
    public boolean updateApplicationStatus(int applicationId, String status, Integer recruiterId) {
        String sql = "UPDATE JobApplications SET status = ?, recruiterId = ? WHERE applicationId = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, status);
            if (recruiterId != null) {
                stmt.setInt(2, recruiterId);
            } else {
                stmt.setNull(2, java.sql.Types.INTEGER);
            }
            stmt.setInt(3, applicationId);
            int rowsUpdated = stmt.executeUpdate();
            if (rowsUpdated == 0) {
                System.err.println("No rows updated for applicationId: " + applicationId +
                        ", recruiterId: " + recruiterId + ", status: " + status);
            }
            return rowsUpdated > 0;
        } catch (SQLException e) {
            System.err.println("SQLException in updateApplicationStatus: " + e.getMessage());
            System.err.println("SQLState: " + e.getSQLState());
            System.err.println("ErrorCode: " + e.getErrorCode());
            e.printStackTrace();
            return false;
        }
    }

    // New method to fetch a single application by ID
    public JobApplication getApplicationById(int applicationId) {
        String sql = "SELECT a.applicationId, a.jobId, p.JobTitle, a.seekerId, a.fullName, a.email, a.phone, " +
                "a.coverLetter, a.resumeFile, a.appliedAt, a.status, a.recruiterId " +
                "FROM JobApplications a " +
                "JOIN Posts p ON a.jobId = p.JobID " +
                "WHERE a.applicationId = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, applicationId);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                JobApplication app = new JobApplication();
                app.setApplicationId(rs.getInt("applicationId"));
                app.setJobId(rs.getInt("jobId"));
                app.setSeekerId(rs.getInt("seekerId"));
                app.setRecruiterId(rs.getInt("recruiterId"));
                app.setJobTitle(rs.getString("JobTitle"));
                app.setFullName(rs.getString("fullName"));
                app.setEmail(rs.getString("email"));
                app.setPhone(rs.getString("phone"));
                app.setCoverLetter(rs.getString("coverLetter"));
                app.setResumeFile(rs.getString("resumeFile"));
                app.setAppliedAt(rs.getTimestamp("appliedAt"));
                app.setStatus(rs.getString("status"));
                return app;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    // In JobApplicationDAO.java
    public int getTotalApplicationsCount(int companyId) {
        String sql = "SELECT COUNT(*) FROM JobApplications ja JOIN Posts p ON ja.jobId = p.JobID WHERE p.CompanyID = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, companyId);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public int getNewApplicationsCount(int companyId) {
        String sql = "SELECT COUNT(*) FROM JobApplications ja JOIN Posts p ON ja.jobId = p.JobID WHERE p.CompanyID = ? AND ja.status = 'Pending'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, companyId);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    // Delete an application by ID
    public boolean deleteApplication(int applicationId) {
        String sql = "DELETE FROM JobApplications WHERE applicationId = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, applicationId);
            int rowsDeleted = stmt.executeUpdate();
            return rowsDeleted > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<JobApplication> getApplicationsByCompanyId(int companyId) {
        List<JobApplication> applications = new ArrayList<>();
        String sql = "SELECT ja.* FROM JobApplications ja JOIN Posts p ON ja.jobId = p.JobID WHERE p.companyId = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, companyId);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                JobApplication app = new JobApplication();
                app.setApplicationId(rs.getInt("applicationId"));
                app.setJobId(rs.getInt("jobId"));
                //app.setUserId(rs.getInt("userId")); ?????????????????????????????????????????????????????????/
                // Set other fields as needed
                applications.add(app);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return applications;
    }


    // Update an existing job application (all details)
    public boolean updateApplication(JobApplication app) {
        String sql = "UPDATE JobApplications SET fullName = ?, email = ?, phone = ?, " +
                "coverLetter = ?, resumeFile = ?, updatedAt = GETDATE() " +
                "WHERE applicationId = ? AND seekerId = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, app.getFullName());
            stmt.setString(2, app.getEmail());
            stmt.setString(3, app.getPhone());
            stmt.setString(4, app.getCoverLetter());
            stmt.setString(5, app.getResumeFile());
            stmt.setInt(6, app.getApplicationId());
            stmt.setInt(7, app.getSeekerId());

            int rowsUpdated = stmt.executeUpdate();
            return rowsUpdated > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

}