package dao;

import model.JobSeekerProfile;
import util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class JobSeekerProfileDAO {

    // Fetch profile by seekerId
    public JobSeekerProfile getProfileBySeekerId(int seekerId) {
        String sql = "SELECT * FROM JobSeekerProfile WHERE seekerId = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, seekerId);
            ResultSet rs = ps.executeQuery();

            if(rs.next()) {
                JobSeekerProfile profile = new JobSeekerProfile();
                profile.setProfileId(rs.getInt("profileId"));
                profile.setSeekerId(rs.getInt("seekerId"));
                profile.setTitle(rs.getString("title"));
                profile.setLocation(rs.getString("location"));
                profile.setAbout(rs.getString("about"));
                profile.setExperience(rs.getString("experience"));
                profile.setEducation(rs.getString("education"));
                profile.setSkills(rs.getString("skills"));
                profile.setProfilePic(rs.getString("profilePic"));
                return profile;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return null; // no profile found
    }

    // Save new CV/Profile
    public void saveProfile(JobSeekerProfile profile) {
        String sql = "INSERT INTO JobSeekerProfile(seekerId, title, location, about, experience, education, skills, profilePic) " +
                "VALUES (?,?,?,?,?,?,?,?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, profile.getSeekerId());
            ps.setString(2, profile.getTitle());
            ps.setString(3, profile.getLocation());
            ps.setString(4, profile.getAbout());
            ps.setString(5, profile.getExperience());
            ps.setString(6, profile.getEducation());
            ps.setString(7, profile.getSkills());
            ps.setString(8, profile.getProfilePic());

            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public static int getJobSeekersCount() {
        String sql = "SELECT COUNT(*) FROM Users WHERE role = 'JobSeeker'";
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

}
