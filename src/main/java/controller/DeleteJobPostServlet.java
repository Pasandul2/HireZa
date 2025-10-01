package controller;

import dao.JobPostDAO;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.io.PrintWriter;

@WebServlet("/DeleteJobPostServlet")
public class DeleteJobPostServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        // Check if user is logged in and has admin privileges
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            sendErrorResponse(response, "Unauthorized access");
            return;
        }

        PrintWriter out = response.getWriter();

        try {
            // Get job ID from request
            String jobIdParam = request.getParameter("jobId");

            if (jobIdParam == null || jobIdParam.trim().isEmpty()) {
                sendErrorResponse(out, "Job ID is required");
                return;
            }

            int jobId = Integer.parseInt(jobIdParam);

            // Validate job ID
            if (jobId <= 0) {
                sendErrorResponse(out, "Invalid Job ID");
                return;
            }

            // Delete the job post
            JobPostDAO jobPostDAO = new JobPostDAO();
            boolean success = jobPostDAO.deleteJobPostById(jobId);

            if (success) {
                sendSuccessResponse(out, "Job post deleted successfully");
                System.out.println("Job post with ID " + jobId + " deleted successfully");
            } else {
                sendErrorResponse(out, "Job post not found or already deleted");
            }

        } catch (NumberFormatException e) {
            sendErrorResponse(out, "Invalid Job ID format. Please provide a valid number.");
        } catch (Exception e) {
            e.printStackTrace();
            sendErrorResponse(out, "System error: " + e.getMessage());
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Redirect POST requests or show error for GET
        response.setContentType("application/json");
        PrintWriter out = response.getWriter();
        sendErrorResponse(out, "GET method not supported. Use POST.");
    }

    private void sendSuccessResponse(PrintWriter out, String message) {
        out.print("{\"success\": true, \"message\": \"" + message + "\"}");
        out.flush();
    }

    private void sendErrorResponse(PrintWriter out, String message) {
        out.print("{\"success\": false, \"message\": \"" + message + "\"}");
        out.flush();
    }

    private void sendErrorResponse(HttpServletResponse response, String message) throws IOException {
        response.setContentType("application/json");
        PrintWriter out = response.getWriter();
        sendErrorResponse(out, message);
    }
}