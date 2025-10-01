package controller;

import dao.JobPostDAO;
import dao.CompanyDAO;
import model.JobPost;
import model.Company;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Map;
import com.google.gson.Gson;
import com.google.gson.JsonObject;

@WebServlet("/DashboardServlet")
public class DashboardServlet extends HttpServlet {
    private JobPostDAO jobPostDAO;
    private CompanyDAO companyDAO;
    private Gson gson;

    @Override
    public void init() throws ServletException {
        jobPostDAO = new JobPostDAO();
        companyDAO = new CompanyDAO();
        gson = new Gson();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        JsonObject jsonResponse = new JsonObject();

        try {
            HttpSession session = request.getSession(false);
            if (session == null || session.getAttribute("user") == null) {
                jsonResponse.addProperty("success", false);
                jsonResponse.addProperty("message", "User not logged in");
                out.print(jsonResponse.toString());
                return;
            }

            if ("getDashboardStats".equals(action)) {
                getDashboardStats(jsonResponse);
            } else if ("getRecentJobPosts".equals(action)) {
                getRecentJobPosts(jsonResponse);
            } else if ("getPendingPosts".equals(action)) {
                getPendingPosts(jsonResponse);
            } else if ("getApprovedPosts".equals(action)) {
                getApprovedPosts(jsonResponse);
            } else if ("getRejectedPosts".equals(action)) {
                getRejectedPosts(jsonResponse);
            } else {
                jsonResponse.addProperty("success", false);
                jsonResponse.addProperty("message", "Invalid action");
            }

            out.print(jsonResponse.toString());

        } catch (Exception e) {
            e.printStackTrace();
            jsonResponse.addProperty("success", false);
            jsonResponse.addProperty("message", "Error processing request: " + e.getMessage());
            out.print(jsonResponse.toString());
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        JsonObject jsonResponse = new JsonObject();

        try {
            HttpSession session = request.getSession(false);
            if (session == null || session.getAttribute("user") == null) {
                jsonResponse.addProperty("success", false);
                jsonResponse.addProperty("message", "User not logged in");
                out.print(jsonResponse.toString());
                return;
            }

            if ("updateJobPostStatus".equals(action)) {
                updateJobPostStatus(request, jsonResponse);
            } else if ("deleteJobPost".equals(action)) {
                deleteJobPost(request, jsonResponse);
            } else {
                jsonResponse.addProperty("success", false);
                jsonResponse.addProperty("message", "Invalid action");
            }

            out.print(jsonResponse.toString());

        } catch (Exception e) {
            e.printStackTrace();
            jsonResponse.addProperty("success", false);
            jsonResponse.addProperty("message", "Error processing request: " + e.getMessage());
            out.print(jsonResponse.toString());
        }
    }

    private void getDashboardStats(JsonObject jsonResponse) {
        try {
            int pendingCount = jobPostDAO.getTotalPendingCount();
            int approvedCount = jobPostDAO.getApprovedJobPosts().size();
            int rejectedCount = jobPostDAO.getRejectedJobPosts().size();
            int todaySubmittedCount = jobPostDAO.getTodaySubmittedCount();
            int urgentReviewCount = jobPostDAO.getUrgentReviewCount();
            double averageReviewTime = jobPostDAO.getAverageReviewTime();

            jsonResponse.addProperty("success", true);
            jsonResponse.addProperty("pendingCount", pendingCount);
            jsonResponse.addProperty("approvedCount", approvedCount);
            jsonResponse.addProperty("rejectedCount", rejectedCount);
            jsonResponse.addProperty("todaySubmittedCount", todaySubmittedCount);
            jsonResponse.addProperty("urgentReviewCount", urgentReviewCount);
            jsonResponse.addProperty("averageReviewTime", averageReviewTime);
            jsonResponse.addProperty("remindersSent", todaySubmittedCount); // Placeholder

        } catch (Exception e) {
            jsonResponse.addProperty("success", false);
            jsonResponse.addProperty("message", "Error retrieving dashboard stats");
        }
    }

    private void getRecentJobPosts(JsonObject jsonResponse) {
        try {
            List<JobPost> recentPosts = jobPostDAO.getAllJobPosts();

            // Limit to 10 most recent posts
            if (recentPosts.size() > 10) {
                recentPosts = recentPosts.subList(0, 10);
            }

            // Create a list of job posts with industry information
            List<Map<String, Object>> postsWithIndustry = new ArrayList<>();

            for (JobPost post : recentPosts) {
                Map<String, Object> postData = new HashMap<>();
                postData.put("jobId", post.getJobId());
                postData.put("jobTitle", post.getJobTitle());
                postData.put("companyName", post.getCompanyName());
                postData.put("companyId", post.getCompanyId());
                postData.put("workMode", post.getWorkMode());
                postData.put("location", post.getLocation());
                postData.put("employmentType", post.getEmploymentType());
                postData.put("salaryRange", post.getSalaryRange());
                postData.put("status", post.getStatus());
                postData.put("createdAt", post.getCreatedAt());

                // Get industry from Company table
                String industry = "Not Specified";
                if (post.getCompanyId() > 0) {
                    Company company = companyDAO.getCompanyByCompanyId(post.getCompanyId());
                    if (company != null && company.getIndustry() != null && !company.getIndustry().trim().isEmpty()) {
                        industry = company.getIndustry();
                    }
                }
                postData.put("industry", industry);

                postsWithIndustry.add(postData);
            }

            jsonResponse.addProperty("success", true);
            jsonResponse.add("recentPosts", gson.toJsonTree(postsWithIndustry));

        } catch (Exception e) {
            e.printStackTrace();
            jsonResponse.addProperty("success", false);
            jsonResponse.addProperty("message", "Error retrieving recent job posts: " + e.getMessage());
        }
    }

    private void getPendingPosts(JsonObject jsonResponse) {
        try {
            List<JobPost> pendingPosts = jobPostDAO.getPendingJobPosts();
            jsonResponse.addProperty("success", true);
            jsonResponse.add("posts", gson.toJsonTree(pendingPosts));

        } catch (Exception e) {
            jsonResponse.addProperty("success", false);
            jsonResponse.addProperty("message", "Error retrieving pending posts");
        }
    }

    private void getApprovedPosts(JsonObject jsonResponse) {
        try {
            List<JobPost> approvedPosts = jobPostDAO.getApprovedJobPosts();
            jsonResponse.addProperty("success", true);
            jsonResponse.add("posts", gson.toJsonTree(approvedPosts));

        } catch (Exception e) {
            jsonResponse.addProperty("success", false);
            jsonResponse.addProperty("message", "Error retrieving approved posts");
        }
    }

    private void getRejectedPosts(JsonObject jsonResponse) {
        try {
            List<JobPost> rejectedPosts = jobPostDAO.getRejectedJobPosts();
            jsonResponse.addProperty("success", true);
            jsonResponse.add("posts", gson.toJsonTree(rejectedPosts));

        } catch (Exception e) {
            jsonResponse.addProperty("success", false);
            jsonResponse.addProperty("message", "Error retrieving rejected posts");
        }
    }

    private void updateJobPostStatus(HttpServletRequest request, JsonObject jsonResponse) {
        try {
            int jobId = Integer.parseInt(request.getParameter("jobId"));
            String status = request.getParameter("status");
            String notes = request.getParameter("notes");

            boolean success = jobPostDAO.updateJobPostStatus(jobId, status, notes);
            jsonResponse.addProperty("success", success);
            if (success) {
                jsonResponse.addProperty("message", "Job post status updated successfully");
            } else {
                jsonResponse.addProperty("message", "Failed to update job post status");
            }

        } catch (Exception e) {
            jsonResponse.addProperty("success", false);
            jsonResponse.addProperty("message", "Error updating job post status");
        }
    }

    private void deleteJobPost(HttpServletRequest request, JsonObject jsonResponse) {
        try {
            int jobId = Integer.parseInt(request.getParameter("jobId"));

            boolean success = jobPostDAO.deleteJobPostById(jobId);
            jsonResponse.addProperty("success", success);
            if (success) {
                jsonResponse.addProperty("message", "Job post deleted successfully");
            } else {
                jsonResponse.addProperty("message", "Failed to delete job post");
            }

        } catch (Exception e) {
            jsonResponse.addProperty("success", false);
            jsonResponse.addProperty("message", "Error deleting job post");
        }
    }
}