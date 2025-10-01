package controller;

import dao.JobApplicationDAO;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.*;
import java.io.*;
import java.nio.file.*;
import java.util.UUID;

@MultipartConfig(
        fileSizeThreshold = 1024*1024,
        maxFileSize = 10*1024*1024,
        maxRequestSize = 20*1024*1024
)
public class SubmitApplicationServlet extends HttpServlet {

    private final JobApplicationDAO applicationDAO = new JobApplicationDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        System.out.println("DEBUG: jobId parameter = " + request.getParameter("jobId"));
        System.out.println("=== SERVLET DEBUGGING ===");
        System.out.println("Request URI: " + request.getRequestURI());
        System.out.println("Query String: " + request.getQueryString());

        // Debug all parameters
        System.out.println("All parameters:");
        request.getParameterMap().forEach((key, values) -> {
            System.out.println("  " + key + " = " + String.join(", ", values));
        });

        String jobIdParam = request.getParameter("jobId");
        System.out.println("DEBUG: Raw jobId parameter = '" + jobIdParam + "'");
        System.out.println("DEBUG: jobId is null? " + (jobIdParam == null));


        request.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);
        Integer seekerId = (session != null) ? (Integer) session.getAttribute("seekerId") : null;
        if (seekerId == null) {
            response.sendRedirect(request.getContextPath() + "/jobseeker/Applynow.jsp?error=loginRequired");
            return;
        }

        int jobId;
        try {
            jobId = Integer.parseInt(request.getParameter("jobId"));
        } catch (Exception e) {
            response.sendRedirect(request.getContextPath() + "/jobseeker/Applynow.jsp?error=invalidJob");
            return;
        }

        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String coverLetter = request.getParameter("coverLetter");

        if (fullName == null || fullName.isEmpty() || email == null || email.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/jobseeker/Applynow.jsp?jobId=" + jobId + "&error=missingFields");
            return;
        }

        Part resumePart = request.getPart("resume");
        if (resumePart == null || resumePart.getSize() == 0) {
            response.sendRedirect(request.getContextPath() + "/jobseeker/Applynow.jsp?jobId=" + jobId + "&error=noResume");
            return;
        }

        String filename = Paths.get(resumePart.getSubmittedFileName()).getFileName().toString();
        String ext = filename.substring(filename.lastIndexOf(".")).toLowerCase();
        if (!ext.equals(".pdf") && !ext.equals(".doc") && !ext.equals(".docx")) {
            response.sendRedirect(request.getContextPath() + "/jobseeker/Applynow.jsp?jobId=" + jobId + "&error=badFileType");
            return;
        }

        String uploadsDir = getServletContext().getRealPath("") + File.separator + "uploads" + File.separator + "resumes";
        Files.createDirectories(Paths.get(uploadsDir));

        String storedName = "resume_" + seekerId + "_" + UUID.randomUUID() + ext;
        Path filePath = Paths.get(uploadsDir, storedName);
        try (InputStream in = resumePart.getInputStream()) {
            Files.copy(in, filePath, StandardCopyOption.REPLACE_EXISTING);
        }

        String relativePath = "uploads/resumes/" + storedName;
        boolean success = applicationDAO.insert(jobId, seekerId, fullName, email, phone, coverLetter, relativePath);

        if (success) {
            response.sendRedirect(request.getContextPath() + "/jobseeker/Searchjobs.jsp?jobId=" + jobId + "&applied=1");
        } else {
            response.sendRedirect(request.getContextPath() + "/jobseeker/Applynow.jsp?jobId=" + jobId + "&error=db");
        }
        System.out.println("DEBUG: seekerId=" + seekerId);
        System.out.println("DEBUG: jobId param=" + request.getParameter("jobId"));

    }

}
