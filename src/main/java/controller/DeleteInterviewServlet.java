package servlet;

import dao.InterviewDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/DeleteInterviewServlet")
public class DeleteInterviewServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            int interviewId = Integer.parseInt(request.getParameter("interviewId"));
            InterviewDAO interviewDAO = new InterviewDAO();
            boolean success = interviewDAO.deleteInterview(interviewId);
            if (success) {
                response.sendRedirect(request.getContextPath() + "/Recruiter/recruiter_dashboard.jsp?success=Interview deleted successfully");
            } else {
                response.sendRedirect(request.getContextPath() + "/Recruiter/recruiter_dashboard.jsp?error=Failed to delete interview");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/Recruiter/recruiter_dashboard.jsp?error=An error occurred");
        }
    }
}