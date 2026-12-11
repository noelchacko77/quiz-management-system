package com.quizapp.servlet;

import com.quizapp.dao.BadgeDAO;
import com.quizapp.dao.impl.BadgeDAOImpl;
import com.quizapp.model.Badge;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/admin/badges")
public class ManageBadgesServlet extends HttpServlet {

    private final BadgeDAO badgeDAO = new BadgeDAOImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setAttribute("badges", badgeDAO.getAllBadges());

        String editId = request.getParameter("edit");
        if (editId != null) {
            try {
                request.setAttribute("editBadge", badgeDAO.getBadgeById(Integer.parseInt(editId)));
            } catch (NumberFormatException ignored) {
                
            }
        }

        request.getRequestDispatcher("/admin/manage-badges.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("delete".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            badgeDAO.deleteBadge(id);

        } else if ("add".equals(action) || "update".equals(action)) {
            Badge badge = new Badge();
            if ("update".equals(action)) {
                badge.setId(Integer.parseInt(request.getParameter("id")));
            }
            badge.setName(request.getParameter("name"));
            badge.setDescription(request.getParameter("description"));
            String icon = request.getParameter("icon");
            badge.setIcon((icon == null || icon.trim().isEmpty()) ? "🏅" : icon.trim());
            badge.setMinPercentage(Integer.parseInt(request.getParameter("minPercentage")));

            if ("add".equals(action)) {
                badgeDAO.addBadge(badge);
            } else {
                badgeDAO.updateBadge(badge);
            }
        }

        response.sendRedirect(request.getContextPath() + "/admin/badges");
    }
}
