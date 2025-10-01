package controller;

import dao.JobApplicationDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/DeleteApplicationServlet")
public class DeleteApplicationServlet extends HttpServlet {

    private JobApplicationDAO jobAppDAO = new JobApplicationDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String appIdStr = request.getParameter("applicationId");

        if (appIdStr != null && !appIdStr.isEmpty()) {
            try {
                int applicationId = Integer.parseInt(appIdStr);

                boolean deleted = jobAppDAO.deleteApplication(applicationId);

                if (deleted) {
                    response.sendRedirect(request.getContextPath() + "/jobseeker/Myapplication?msg=deleted");
                } else {
                    response.sendRedirect(request.getContextPath() + "/jobseeker/Myapplication?error=delete_failed");
                }

            } catch (NumberFormatException e) {
                response.sendRedirect(request.getContextPath() + "/jobseeker/Myapplication?error=invalid_id");
            }
        } else {
            response.sendRedirect(request.getContextPath() + "/jobseeker/Myapplication?error=invalid_id");
        }
    }
}
