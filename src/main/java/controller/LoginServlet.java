/*package controller;

import dao.UserDAO;
import dao.CompanyDAO;
import dao.RecruiterDAO;
import dao.AdminDAO;
import model.User;
import model.Admin;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    private UserDAO userDAO = new UserDAO();
    private CompanyDAO companyDAO = new CompanyDAO();
    private RecruiterDAO recruiterDAO = new RecruiterDAO();
    private AdminDAO adminDAO = new AdminDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String role = request.getParameter("role");

        User user = null;

        // First try to authenticate as admin using AdminDAO
        Admin admin = adminDAO.getAdminByUsername(username);
        if (admin != null) {
            // Verify admin password using AdminDAO's verification method
            if (adminDAO.verifyAdminPassword(admin.getId(), password)) {
                // Convert Admin to User for session compatibility
                user = new User();
                user.setId(admin.getId());
                user.setFullName(admin.getFullName());
                user.setUsername(admin.getUsername());
                user.setEmail(admin.getEmail());
                user.setPhone(admin.getPhone());
                user.setRole("Admin");
            }
        } else {
            // If not admin, try regular user authentication
            user = userDAO.loginUser(username, password, role);
        }

        if (user != null) {
            // Create session
            HttpSession session = request.getSession();
            session.setAttribute("user", user);
            session.setAttribute("seekerId", user.getId());

            // Redirect based on role
            String userRole = user.getRole();
            switch (userRole) {
                case "Admin":
                case "admin":
                    // Save adminId in session for later use
                    session.setAttribute("adminId", user.getId());
                    response.sendRedirect(request.getContextPath() + "/admin/dashboard.jsp");
                    break;
                case "AdminAssistant":
                    response.sendRedirect(request.getContextPath() + "/Assistant/Dashboard.jsp");
                    break;
                case "Recruiter":
                    // Check if recruiter profile is completed
                    boolean profileCompletedRecruiter = recruiterDAO.isRecruiterProfileCompleted(user.getId());
                    if (!profileCompletedRecruiter) {
                        response.sendRedirect(request.getContextPath() + "/recruiter/profile");
                    } else {
                        response.sendRedirect(request.getContextPath() + "/Recruiter/recruiter_dashboard.jsp");
                    }
                    break;
                case "Employer":
                    // Check if company profile exists
                    boolean profileCompleted = companyDAO.isCompanyProfileCompleted(user.getId());
                    if (!profileCompleted) {
                        response.sendRedirect(request.getContextPath() + "/Employer/company_profile.jsp");
                    } else {
                        response.sendRedirect(request.getContextPath() + "/Employer/employer_dashboard.jsp");
                    }
                    break;
                case "JobCounsellor":
                    response.sendRedirect(request.getContextPath() + "/Councelors/counsellor_dashboard.jsp");
                    break;
                default: // Job Seeker
                    response.sendRedirect(request.getContextPath() + "/jobseeker/home.jsp");
                    break;
            }
        } else {
            // Login failed, redirect back to signin.jsp with error message
            response.sendRedirect(request.getContextPath() + "/jobseeker/signin.jsp?error=1");
        }
    }
}*/


package controller;

import dao.UserDAO;
import dao.CompanyDAO;
import dao.RecruiterDAO;
import dao.AdminDAO;
import model.User;
import model.Admin;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    private UserDAO userDAO = new UserDAO();
    private CompanyDAO companyDAO = new CompanyDAO();
    private RecruiterDAO recruiterDAO = new RecruiterDAO();
    private AdminDAO adminDAO = new AdminDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String role = request.getParameter("role");

        User user = null;

        // First try to authenticate as admin using AdminDAO
        Admin admin = adminDAO.getAdminByUsername(username);
        if (admin != null) {
            // Verify admin password using AdminDAO's verification method
            if (adminDAO.verifyAdminPassword(admin.getId(), password)) {
                // Convert Admin to User for session compatibility
                user = new User();
                user.setId(admin.getId());
                user.setFullName(admin.getFullName());
                user.setUsername(admin.getUsername());
                user.setEmail(admin.getEmail());
                user.setPhone(admin.getPhone());
                user.setRole("Admin");
            }
        } else {
            // If not admin, try regular user authentication
            user = userDAO.loginUser(username, password, role);
        }

        if (user != null) {
            // Create session
            HttpSession session = request.getSession();
            session.setAttribute("user", user);
            session.setAttribute("seekerId", user.getId());

            // Redirect based on role
            String userRole = user.getRole();
            switch (userRole) {
                case "Admin":
                case "admin":
                    // Save adminId in session for later use
                    session.setAttribute("adminId", user.getId());
                    response.sendRedirect(request.getContextPath() + "/admin/dashboard.jsp");
                    break;
                case "AdminAssistant":
                    response.sendRedirect(request.getContextPath() + "/Assistant/Dashboard.jsp");
                    break;
                case "Recruiter":
                    // Check if recruiter profile is completed
                    boolean profileCompletedRecruiter = recruiterDAO.isRecruiterProfileCompleted(user.getId());
                    if (!profileCompletedRecruiter) {
                        response.sendRedirect(request.getContextPath() + "/recruiter/profile");
                    } else {
                        response.sendRedirect(request.getContextPath() + "/Recruiter/recruiter_dashboard.jsp");
                    }
                    break;
                case "Employer":
                    // Check if company profile exists
                    boolean profileCompleted = companyDAO.isCompanyProfileCompleted(user.getId());
                    if (!profileCompleted) {
                        response.sendRedirect(request.getContextPath() + "/Employer/company_profile.jsp");
                    } else {
                        response.sendRedirect(request.getContextPath() + "/Employer/employer_dashboard.jsp");
                    }
                    break;
                case "JobCounsellor":
                    response.sendRedirect(request.getContextPath() + "/Counselor/Counselor_dashboard.jsp");
                    break;
                default: // Job Seeker
                    response.sendRedirect(request.getContextPath() + "/jobseeker/home.jsp");
                    break;
            }
        } else {
            // Login failed, redirect back to signin.jsp with error message
            response.sendRedirect(request.getContextPath() + "/jobseeker/signin.jsp?error=1");
        }
    }
}