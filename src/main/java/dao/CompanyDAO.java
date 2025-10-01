package dao;

import model.Company;
import util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class CompanyDAO {

    public boolean isCompanyProfileCompleted(int userId) {
        String sql = "SELECT profileCompleted FROM Company WHERE userId = ?";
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

    public boolean saveCompanyProfile(Company company) {
        String sql = "INSERT INTO Company (userId, companyName, industry, description, website, address, city, state, zipCode, contactNumber, companySize, foundedYear, workMode, employmentTypes, companyEmail, aboutUs, profileCompleted, createdAt, updatedAt, logo) " +
                "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 1, GETDATE(), GETDATE(), ?)";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, company.getUserId());
            stmt.setString(2, company.getCompanyName());
            stmt.setString(3, company.getIndustry());
            stmt.setString(4, company.getDescription());
            stmt.setString(5, company.getWebsite());
            stmt.setString(6, company.getAddress());
            stmt.setString(7, company.getCity());
            stmt.setString(8, company.getState());
            stmt.setString(9, company.getZipCode());
            stmt.setString(10, company.getContactNumber());
            stmt.setString(11, company.getCompanySize());
            stmt.setInt(12, company.getFoundedYear());
            stmt.setString(13, company.getWorkMode());
            stmt.setString(14, company.getEmploymentTypes());
            stmt.setString(15, company.getCompanyEmail());
            stmt.setString(16, company.getAboutUs());
            if (company.getLogo() != null) {
                stmt.setBytes(17, company.getLogo());
            } else {
                stmt.setNull(17, java.sql.Types.BINARY);
            }

            int rowsInserted = stmt.executeUpdate();
            return rowsInserted > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean updateCompanyProfile(Company company) {
        String sql = "UPDATE Company SET companyName = ?, industry = ?, description = ?, website = ?, address = ?, city = ?, state = ?, zipCode = ?, contactNumber = ?, companySize = ?, foundedYear = ?, workMode = ?, employmentTypes = ?, companyEmail = ?, aboutUs = ?, updatedAt = GETDATE(), logo = ? WHERE userId = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, company.getCompanyName());
            stmt.setString(2, company.getIndustry());
            stmt.setString(3, company.getDescription());
            stmt.setString(4, company.getWebsite());
            stmt.setString(5, company.getAddress());
            stmt.setString(6, company.getCity());
            stmt.setString(7, company.getState());
            stmt.setString(8, company.getZipCode());
            stmt.setString(9, company.getContactNumber());
            stmt.setString(10, company.getCompanySize());
            stmt.setInt(11, company.getFoundedYear());
            stmt.setString(12, company.getWorkMode());
            stmt.setString(13, company.getEmploymentTypes());
            stmt.setString(14, company.getCompanyEmail());
            stmt.setString(15, company.getAboutUs());
            if (company.getLogo() != null) {
                stmt.setBytes(16, company.getLogo());
            } else {
                stmt.setNull(16, java.sql.Types.BINARY);
            }
            stmt.setInt(17, company.getUserId());

            int rowsUpdated = stmt.executeUpdate();
            return rowsUpdated > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean deleteCompanyProfile(int userId) {
        String sql = "DELETE FROM Company WHERE userId = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, userId);
            int rowsDeleted = stmt.executeUpdate();
            return rowsDeleted > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public Company getCompanyByUserId(int userId) {
        String sql = "SELECT * FROM Company WHERE userId = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, userId);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                Company company = new Company();
                company.setCompanyId(rs.getInt("companyId"));
                company.setUserId(rs.getInt("userId"));
                company.setCompanyName(rs.getString("companyName"));
                company.setIndustry(rs.getString("industry"));
                company.setDescription(rs.getString("description"));
                company.setWebsite(rs.getString("website"));
                company.setAddress(rs.getString("address"));
                company.setCity(rs.getString("city"));
                company.setState(rs.getString("state"));
                company.setZipCode(rs.getString("zipCode"));
                company.setContactNumber(rs.getString("contactNumber"));
                company.setCompanySize(rs.getString("companySize"));
                company.setFoundedYear(rs.getInt("foundedYear"));
                company.setWorkMode(rs.getString("workMode"));
                company.setEmploymentTypes(rs.getString("employmentTypes"));
                company.setCompanyEmail(rs.getString("companyEmail"));
                company.setAboutUs(rs.getString("aboutUs"));
                company.setProfileCompleted(rs.getBoolean("profileCompleted"));
                company.setLogo(rs.getBytes("logo"));
                return company;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public Company getCompanyByCompanyId(int companyId) {
        String sql = "SELECT * FROM Company WHERE companyId = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, companyId);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                Company company = new Company();
                company.setCompanyId(rs.getInt("companyId"));
                company.setUserId(rs.getInt("userId"));
                company.setCompanyName(rs.getString("companyName"));
                company.setIndustry(rs.getString("industry"));
                company.setDescription(rs.getString("description"));
                company.setWebsite(rs.getString("website"));
                company.setAddress(rs.getString("address"));
                company.setCity(rs.getString("city"));
                company.setState(rs.getString("state"));
                company.setZipCode(rs.getString("zipCode"));
                company.setContactNumber(rs.getString("contactNumber"));
                company.setCompanySize(rs.getString("companySize"));
                company.setFoundedYear(rs.getInt("foundedYear"));
                company.setWorkMode(rs.getString("workMode"));
                company.setEmploymentTypes(rs.getString("employmentTypes"));
                company.setCompanyEmail(rs.getString("companyEmail"));
                company.setAboutUs(rs.getString("aboutUs"));
                company.setProfileCompleted(rs.getBoolean("profileCompleted"));
                company.setLogo(rs.getBytes("logo"));
                return company;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public String getIndustryByCompanyId(int companyId) {
        String sql = "SELECT industry FROM Company WHERE companyId = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, companyId);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return rs.getString("industry");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public static int getEmployersCount() {
        String sql = "SELECT COUNT(*) FROM Users WHERE role = 'Employer'";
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

    public int getCompaniesCount() {
        String sql = "SELECT COUNT(*) FROM Company";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
}