package controller;

import dao.RecruiterDAO;
import model.Recruiter;
import model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/recruiter/profile")
public class RecruiterProfileServlet extends HttpServlet {
    private RecruiterDAO recruiterDAO = new RecruiterDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null || !"Recruiter".equals(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/jobseeker/signin.jsp");
            return;
        }
        Recruiter recruiter = recruiterDAO.getRecruiterByUserId(user.getId());
        request.setAttribute("recruiter", recruiter);
        request.getRequestDispatcher("/Recruiter/recruiter_profile.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null || !"Recruiter".equals(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/jobseeker/signin.jsp");
            return;
        }
        String position = request.getParameter("position");
        String bio = request.getParameter("bio");
        Recruiter recruiter = recruiterDAO.getRecruiterByUserId(user.getId());
        if (recruiter != null) {
            recruiter.setPosition(position);
            recruiter.setBio(bio);
            recruiter.setProfileCompleted(true);
            if (recruiterDAO.updateRecruiter(recruiter)) {
                response.sendRedirect(request.getContextPath() + "/Recruiter/recruiter_dashboard.jsp");
                return;
            }
        }
        response.sendRedirect(request.getContextPath() + "/recruiter/profile?error=1");
    }
}