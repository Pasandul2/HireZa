package controller;

import dao.JobApplicationDAO;
import model.JobApplication;

import javax.servlet.ServletException;

import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;



public class MyApplicationsServlet extends HttpServlet {

    private final JobApplicationDAO applicationDAO = new JobApplicationDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {


        // Retrieve seekerId from session
        HttpSession session = request.getSession(false);
        Integer seekerId = (session != null) ? (Integer) session.getAttribute("seekerId") : null;

        // If user is not logged in, redirect to login page
        if (seekerId == null) {
            response.sendRedirect(request.getContextPath() + "/jobseeker/login.jsp?error=loginRequired");
            return;
        }

        // Fetch applied jobs for the seeker
        List<JobApplication> appliedJobs = applicationDAO.getApplicationsBySeeker(seekerId);
        System.out.println("Found " + appliedJobs.size() + " applications for seeker " + seekerId);

        // Set list as request attribute for JSP
        request.setAttribute("appliedJobs", appliedJobs);

        // Forward to JSP page for display
        request.getRequestDispatcher("/jobseeker/Myapplication.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Redirect POST requests to GET
        doGet(request, response);

    }
}
