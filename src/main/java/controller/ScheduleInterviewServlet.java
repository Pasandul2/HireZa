package servlet;

import dao.InterviewDAO;
import dao.JobApplicationDAO;
import model.Interview;
import model.JobApplication;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.time.LocalDateTime;

@WebServlet("/ScheduleInterviewServlet")
public class ScheduleInterviewServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            Interview interview = new Interview();
            int applicationId = Integer.parseInt(request.getParameter("applicationId"));
            interview.setApplicationId(applicationId);
            interview.setCompanyId(Integer.parseInt(request.getParameter("companyId")));
            interview.setUserId(Integer.parseInt(request.getParameter("userId")));

            // Fetch jobId from JobApplication
            JobApplicationDAO applicationDAO = new JobApplicationDAO();
            JobApplication application = applicationDAO.getApplicationById(applicationId);
            if (application == null) {
                response.sendRedirect(request.getContextPath() + "/Recruiter/schedule_interview.jsp?error=Invalid application ID");
                return;
            }
            interview.setJobId(application.getJobId());

            interview.setInterviewer(request.getParameter("interviewer"));
            interview.setLocation(request.getParameter("location"));
            interview.setMode(request.getParameter("mode"));
            interview.setScheduledAt(LocalDateTime.parse(request.getParameter("scheduledAt")));
            interview.setDurationMinutes(Integer.parseInt(request.getParameter("durationMinutes")));
            interview.setNotes(request.getParameter("notes"));
            interview.setStatus(request.getParameter("status"));

            InterviewDAO interviewDAO = new InterviewDAO();
            boolean success = interviewDAO.saveInterview(interview);

            if (success) {
                response.sendRedirect(request.getContextPath() + "/Recruiter/recruiter_dashboard.jsp?success=Interview scheduled successfully");
            } else {
                response.sendRedirect(request.getContextPath() + "/Recruiter/schedule_interview.jsp?error=Failed to schedule interview");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/Recruiter/schedule_interview.jsp?error=An error occurred");
        }
    }
}