package controller;

import dao.JobPostDAO;
import model.JobPost;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class JobDetailsServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int jobId = Integer.parseInt(request.getParameter("jobId"));
        int companyId = Integer.parseInt(request.getParameter("companyId"));

        JobPostDAO dao = new JobPostDAO();
        JobPost job = dao.getJobPostById(jobId, companyId);

        request.setAttribute("job", job);
        RequestDispatcher dispatcher = request.getRequestDispatcher("/jobseeker/Jobdetails.jsp");
        dispatcher.forward(request, response);

        System.out.println("jobId = " + jobId + ", companyId = " + companyId);
        System.out.println("Job fetched = " + job);

    }
}


