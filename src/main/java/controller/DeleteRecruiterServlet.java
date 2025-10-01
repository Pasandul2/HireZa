package controller;

import dao.CompanyDAO;
import dao.RecruiterDAO;
import dao.UserDAO;
import model.Company;
import model.Recruiter;
import model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/company/delete-recruiter")
public class DeleteRecruiterServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAO();
    private RecruiterDAO recruiterDAO = new RecruiterDAO();
    private CompanyDAO companyDAO = new CompanyDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User employer = (User) session.getAttribute("user");
        if (employer == null || !"Employer".equals(employer.getRole())) {
            response.sendRedirect(request.getContextPath() + "/jobseeker/signin.jsp");
            return;
        }

        int recruiterUserId = Integer.parseInt(request.getParameter("userId"));
        Recruiter recruiter = recruiterDAO.getRecruiterByUserId(recruiterUserId);
        if (recruiter != null) {
            Company company = companyDAO.getCompanyByUserId(employer.getId());
            if (company != null && recruiter.getCompanyId() == company.getCompanyId()) {
                userDAO.deleteUser(recruiterUserId);  // Cascades to Recruiter table
            }
        }
        response.sendRedirect(request.getContextPath() + "/Employer/manage_recruiters.jsp");
    }
}