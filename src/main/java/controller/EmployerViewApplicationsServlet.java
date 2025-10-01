package controller;

import dao.CompanyDAO;
import dao.JobApplicationDAO;
import dao.JobPostDAO;
import model.Company;
import model.JobApplication;
import model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/company/employer/applications")
public class EmployerViewApplicationsServlet extends HttpServlet {
    private JobApplicationDAO applicationDAO = new JobApplicationDAO();
    private JobPostDAO jobPostDAO = new JobPostDAO();
    private CompanyDAO companyDAO = new CompanyDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null || !"Employer".equals(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/jobseeker/signin.jsp");
            return;
        }

        Company company = companyDAO.getCompanyByUserId(user.getId());
        if (company == null) {
            response.sendRedirect(request.getContextPath() + "/Employer/employer_dashboard.jsp");
            return;
        }

        int jobId;
        try {
            jobId = Integer.parseInt(request.getParameter("jobId"));
            if (jobPostDAO.getJobPostById(jobId).getCompanyId() != company.getCompanyId()) {
                response.sendRedirect(request.getContextPath() + "/Employer/employer_dashboard.jsp");
                return;
            }
        } catch (NumberFormatException e) {
            // If no jobId, show all jobs to select
            request.setAttribute("posts", jobPostDAO.getAllJobPostsByCompanyId(company.getCompanyId()));
            request.getRequestDispatcher("/Employer/select_job.jsp").forward(request, response);
            return;
        }

        List<JobApplication> applications = applicationDAO.getApplicationsByJobId(jobId);
        request.setAttribute("applications", applications);
        request.setAttribute("jobId", jobId);
        request.getRequestDispatcher("/Employer/employer_view_applications.jsp").forward(request, response);
    }
}