package controller;

import dao.JobSeekerProfileDAO;
import model.JobSeekerProfile;
import model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;


public class EditProfileServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int seekerId = user.getId();

        JobSeekerProfileDAO dao = new JobSeekerProfileDAO();
        JobSeekerProfile profile = dao.getProfileBySeekerId(seekerId);

        request.setAttribute("profile", profile);
        request.getRequestDispatcher("/jobseeker/completeProfile.jsp").forward(request, response);
    }
}
