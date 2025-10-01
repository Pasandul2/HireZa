package controller;

import dao.CompanyDAO;
import dao.RecruiterActivityDAO;
import model.Company;
import model.RecruiterActivityLog;
import model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/company/recruiter-activity")
public class RecruiterActivityServlet extends HttpServlet {
    private RecruiterActivityDAO activityDAO = new RecruiterActivityDAO();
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

        List<RecruiterActivityLog> activities = activityDAO.getActivitiesByCompanyId(company.getCompanyId());
        request.setAttribute("activities", activities);
        request.getRequestDispatcher("/Employer/recruiter_activity.jsp").forward(request, response);
    }
}