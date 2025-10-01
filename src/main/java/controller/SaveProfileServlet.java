package controller;

import dao.JobSeekerProfileDAO;
import model.JobSeekerProfile;
import model.User;
import util.DBConnection;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.File;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;


@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 1, // 1MB
        maxFileSize = 1024 * 1024 * 10,      // 10MB
        maxRequestSize = 1024 * 1024 * 15)   // 15MB
public class SaveProfileServlet extends HttpServlet {

    private static final String UPLOAD_DIR = "uploads";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int seekerId = user.getId();

        String title = request.getParameter("title");
        String location = request.getParameter("location");
        String about = request.getParameter("about");
        String experience = request.getParameter("experience");
        String education = request.getParameter("education");
        String skills = request.getParameter("skills");

        // Handle file upload
        Part filePart = request.getPart("profilePic");
        String fileName = null;
        if (filePart != null && filePart.getSize() > 0) {
            fileName = System.currentTimeMillis() + "_" + filePart.getSubmittedFileName();
            String uploadPath = getServletContext().getRealPath("") + File.separator + UPLOAD_DIR;
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdir();
            filePart.write(uploadPath + File.separator + fileName);
        }

        try (Connection con = DBConnection.getConnection()) {
            JobSeekerProfileDAO dao = new JobSeekerProfileDAO();
            JobSeekerProfile existingProfile = dao.getProfileBySeekerId(seekerId);

            String sql;
            PreparedStatement ps;

            if (existingProfile == null) {
                sql = "INSERT INTO JobSeekerProfile(seekerId, title, location, about, experience, education, skills, profilePic) " +
                        "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
                ps = con.prepareStatement(sql);
                ps.setInt(1, seekerId);
                ps.setString(2, title);
                ps.setString(3, location);
                ps.setString(4, about);
                ps.setString(5, experience);
                ps.setString(6, education);
                ps.setString(7, skills);
                ps.setString(8, fileName);
            } else {
                sql = "UPDATE JobSeekerProfile SET title=?, location=?, about=?, experience=?, education=?, skills=?, profilePic=? WHERE seekerId=?";
                ps = con.prepareStatement(sql);
                ps.setString(1, title);
                ps.setString(2, location);
                ps.setString(3, about);
                ps.setString(4, experience);
                ps.setString(5, education);
                ps.setString(6, skills);
                // If no new file uploaded, keep old filename
                ps.setString(7, fileName != null ? fileName : existingProfile.getProfilePic());
                ps.setInt(8, seekerId);
            }

            ps.executeUpdate();
            response.sendRedirect(request.getContextPath() + "/jobseeker/profile.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error saving profile: " + e.getMessage());
        }
    }
}
