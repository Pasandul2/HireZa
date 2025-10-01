package controller;

import dao.JobSeekerProfileDAO;
import model.JobSeekerProfile;
import model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/recruiter/view-profile")
public class ViewProfileServlet extends HttpServlet {
    private JobSeekerProfileDAO profileDAO = new JobSeekerProfileDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null || !"Recruiter".equals(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/jobseeker/signin.jsp");
            return;
        }

        int seekerId;
        try {
            seekerId = Integer.parseInt(request.getParameter("seekerId"));
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/Recruiter/select_job.jsp");
            return;
        }

        JobSeekerProfile profile = profileDAO.getProfileBySeekerId(seekerId);
        if (profile == null) {
            response.sendRedirect(request.getContextPath() + "/company/applications?jobId=" + request.getParameter("jobId") + "&error=noProfile");
            return;
        }

        request.setAttribute("profile", profile);
        request.getRequestDispatcher("/Recruiter/view_profile.jsp").forward(request, response);
    }
}