package servlet;

import dao.JobApplicationDAO;
import model.JobApplication;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/UpdateApplicationServlet")
public class UpdateApplicationServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int applicationId = Integer.parseInt(request.getParameter("applicationId"));
        int seekerId = (int) request.getSession().getAttribute("seekerId"); // assume you store logged in seekerId

        JobApplicationDAO dao = new JobApplicationDAO();
        JobApplication app = dao.getApplicationById(applicationId);

        if(app != null && app.getSeekerId() == seekerId) {
            request.setAttribute("application", app);
            request.getRequestDispatcher("jobseeker/UpdateApplication.jsp").forward(request, response);
        } else {
            response.sendRedirect("jobseeker/Myapplication.jsp"); // unauthorized access
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int applicationId = Integer.parseInt(request.getParameter("applicationId"));
        int seekerId = (int) request.getSession().getAttribute("seekerId");

        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String coverLetter = request.getParameter("coverLetter");
        String resumeFile = request.getParameter("resumeFile"); // you can handle file upload if needed

        JobApplication app = new JobApplication();
        app.setApplicationId(applicationId);
        app.setSeekerId(seekerId);
        app.setFullName(fullName);
        app.setEmail(email);
        app.setPhone(phone);
        app.setCoverLetter(coverLetter);
        app.setResumeFile(resumeFile);

        JobApplicationDAO dao = new JobApplicationDAO();
        boolean updated = dao.updateApplication(app);

        if(updated) {
            response.sendRedirect("jobseeker/Myapplication.jsp?msg=updated");
        } else {
            response.sendRedirect("jobseeker/Myapplication.jsp?msg=error");
        }
    }
}
