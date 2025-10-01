package controller;

import dao.JobSeekerProfileDAO;
import dao.UserDAO;
import model.JobSeekerProfile;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/CompleteProfileServlet")
public class CompleteProfileServlet extends HttpServlet {

    private JobSeekerProfileDAO profileDAO = new JobSeekerProfileDAO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Integer seekerId = (Integer) session.getAttribute("seekerId");
        if (seekerId == null) {
            response.sendRedirect(request.getContextPath() + "/jobseeker/signin.jsp");
            return;
        }

        // Call non-static method using object
        JobSeekerProfile profile = profileDAO.getProfileBySeekerId(seekerId);

        request.setAttribute("profile", profile);
        request.getRequestDispatcher("/jobseeker/completeProfile.jsp").forward(request, response);
    }
}



