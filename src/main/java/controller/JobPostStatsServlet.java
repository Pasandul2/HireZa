package controller;

import util.DBConnection;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

@WebServlet("/JobPostStatsServlet")
public class JobPostStatsServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int totalPosts = 0;
        int postsThisMonth = 0;

        try (Connection conn = DBConnection.getConnection()) {
            String totalQuery = "SELECT COUNT(*) FROM Posts";
            try (PreparedStatement ps = conn.prepareStatement(totalQuery);
                 ResultSet rs = ps.executeQuery()) {
                if (rs.next()) totalPosts = rs.getInt(1);
            }

            String monthlyQuery = "SELECT COUNT(*) FROM Posts " +
                    "WHERE MONTH(CreatedAt) = MONTH(GETDATE()) " +
                    "AND YEAR(CreatedAt) = YEAR(GETDATE())";
            try (PreparedStatement ps = conn.prepareStatement(monthlyQuery);
                 ResultSet rs = ps.executeQuery()) {
                if (rs.next()) postsThisMonth = rs.getInt(1);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        response.setContentType("application/json");
        response.getWriter().write("{\"totalPosts\":" + totalPosts + ",\"postsThisMonth\":" + postsThisMonth + "}");
    }
}