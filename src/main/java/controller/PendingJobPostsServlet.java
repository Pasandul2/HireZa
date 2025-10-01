package controller;

import dao.JobPostDAO;
import model.JobPost;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

@WebServlet("/PendingJobPostsServlet")
public class PendingJobPostsServlet extends HttpServlet {
    private JobPostDAO jobPostDAO;

    @Override
    public void init() {
        jobPostDAO = new JobPostDAO();
        System.out.println("PendingJobPostsServlet initialized");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        System.out.println("=== PendingJobPostsServlet GET Request ===");

        try {
            // Get pending job posts
            List<JobPost> pendingJobs = jobPostDAO.getPendingJobPosts();

            System.out.println("Retrieved " + (pendingJobs != null ? pendingJobs.size() : 0) + " pending jobs");

            // Set attributes for JSP
            request.setAttribute("pendingJobs", pendingJobs);

            // Forward to JSP
            RequestDispatcher dispatcher = request.getRequestDispatcher("/Assistant/Pending-job-posts.jsp");
            dispatcher.forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            System.err.println("Error in doGet: " + e.getMessage());
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Error retrieving pending job posts: " + e.getMessage());
        }

        System.out.println("=== End of GET Request ===");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/plain");
        response.setCharacterEncoding("UTF-8");
        response.setHeader("Cache-Control", "no-cache");

        PrintWriter out = response.getWriter();

        // Use getParameter with default values to avoid null issues
        String action = request.getParameter("action");
        String jobIdParam = request.getParameter("jobId");

        System.out.println("=== PendingJobPostsServlet POST Request ===");
        System.out.println("Action: " + (action != null ? action : "null"));
        System.out.println("Job ID: " + (jobIdParam != null ? jobIdParam : "null"));

        // Log all parameters for debugging
        java.util.Enumeration<String> paramNames = request.getParameterNames();
        System.out.println("All parameters received:");
        while (paramNames.hasMoreElements()) {
            String paramName = paramNames.nextElement();
            System.out.println("  " + paramName + ": " + request.getParameter(paramName));
        }

        // Validate required parameters with more specific error messages
        if (action == null || action.trim().isEmpty()) {
            System.out.println("Error: Action parameter is missing or empty");
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            out.write("error: Action parameter is required. Received: " + action);
            return;
        }

        if (jobIdParam == null || jobIdParam.trim().isEmpty()) {
            System.out.println("Error: Job ID parameter is missing or empty");
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            out.write("error: Job ID parameter is required. Received: " + jobIdParam);
            return;
        }

        try {
            int jobId = Integer.parseInt(jobIdParam.trim());
            System.out.println("Parsed Job ID: " + jobId);

            // Verify job exists
            JobPost job = jobPostDAO.getJobPostById(jobId);
            if (job == null) {
                System.out.println("Error: Job post not found with ID: " + jobId);
                out.write("error: Job post not found with ID: " + jobId);
                return;
            }

            System.out.println("Found job: ID=" + job.getJobId() +
                    ", Title=" + job.getJobTitle() +
                    ", Current Status=" + job.getStatus() +
                    ", Company=" + job.getCompanyName());

            // Verify job is in pending status
            if (!"pending".equalsIgnoreCase(job.getStatus())) {
                System.out.println("Error: Job post is not in pending status. Current status: " + job.getStatus());
                out.write("error: Job post is not in pending status. Current status: " + job.getStatus());
                return;
            }

            // Process approval or rejection
            if ("approve".equalsIgnoreCase(action)) {
                processApproval(request, jobId, out);
            } else if ("reject".equalsIgnoreCase(action)) {
                processRejection(request, jobId, out);
            } else {
                System.out.println("Error: Invalid action: " + action);
                out.write("error: Invalid action. Use 'approve' or 'reject'");
            }

        } catch (NumberFormatException e) {
            System.out.println("Error: Invalid job ID format: " + jobIdParam);
            e.printStackTrace();
            out.write("error: Invalid job ID format. Must be a number.");
        } catch (Exception e) {
            System.out.println("Error: Internal server error: " + e.getMessage());
            e.printStackTrace();
            out.write("error: Internal server error: " + e.getMessage());
        }

        System.out.println("=== End of POST Request ===");
    }

    private void processApproval(HttpServletRequest request, int jobId, PrintWriter out) {
        try {
            String notes = request.getParameter("notes");
            if (notes == null) notes = "";

            System.out.println("Processing approval for job ID: " + jobId);
            System.out.println("Approval notes: " + notes);

            // Update job status to approved
            boolean success = jobPostDAO.updateJobPostStatus(jobId, "approved", notes);

            if (success) {
                System.out.println("SUCCESS: Job post approved successfully - ID: " + jobId);

                // Verify the update
                JobPost updatedJob = jobPostDAO.getJobPostById(jobId);
                if (updatedJob != null && "approved".equalsIgnoreCase(updatedJob.getStatus())) {
                    System.out.println("VERIFIED: Job status updated to: " + updatedJob.getStatus());
                    out.write("success");
                } else {
                    System.out.println("WARNING: Job approval may not have persisted correctly");
                    out.write("warning: Approval completed but verification failed");
                }
            } else {
                System.out.println("FAILED: Database update failed for job ID: " + jobId);
                out.write("error: Database update failed. Job was not approved.");
            }

        } catch (Exception e) {
            System.out.println("Error during approval process: " + e.getMessage());
            e.printStackTrace();
            out.write("error: Approval process failed: " + e.getMessage());
        }
    }

    private void processRejection(HttpServletRequest request, int jobId, PrintWriter out) {
        try {
            String reason = request.getParameter("reason");
            String details = request.getParameter("details");

            System.out.println("Processing rejection for job ID: " + jobId);
            System.out.println("Rejection reason: " + reason);
            System.out.println("Rejection details: " + details);

            // Validate required rejection parameters
            if (reason == null || reason.trim().isEmpty()) {
                System.out.println("Error: Rejection reason is required");
                out.write("error: Rejection reason is required");
                return;
            }

            if (details == null || details.trim().isEmpty()) {
                System.out.println("Error: Rejection details are required");
                out.write("error: Rejection details are required");
                return;
            }

            String notes = "Rejection Reason: " + reason + ". Details: " + details;

            // Update job status to rejected
            boolean success = jobPostDAO.updateJobPostStatus(jobId, "rejected", notes);

            if (success) {
                System.out.println("SUCCESS: Job post rejected successfully - ID: " + jobId);

                // Verify the update
                JobPost updatedJob = jobPostDAO.getJobPostById(jobId);
                if (updatedJob != null && "rejected".equalsIgnoreCase(updatedJob.getStatus())) {
                    System.out.println("VERIFIED: Job status updated to: " + updatedJob.getStatus());
                    out.write("success");
                } else {
                    System.out.println("WARNING: Job rejection may not have persisted correctly");
                    out.write("warning: Rejection completed but verification failed");
                }
            } else {
                System.out.println("FAILED: Database update failed for job ID: " + jobId);
                out.write("error: Database update failed. Job was not rejected.");
            }

        } catch (Exception e) {
            System.out.println("Error during rejection process: " + e.getMessage());
            e.printStackTrace();
            out.write("error: Rejection process failed: " + e.getMessage());
        }
    }

    @Override
    public void destroy() {
        System.out.println("PendingJobPostsServlet destroyed");
        super.destroy();
    }
}