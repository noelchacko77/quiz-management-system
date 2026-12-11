package com.quizapp.servlet;

import com.quizapp.dao.BadgeDAO;
import com.quizapp.dao.CategoryDAO;
import com.quizapp.dao.ResultDAO;
import com.quizapp.dao.impl.BadgeDAOImpl;
import com.quizapp.dao.impl.CategoryDAOImpl;
import com.quizapp.dao.impl.ResultDAOImpl;
import com.quizapp.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/student/categories")
public class CategoryServlet extends HttpServlet {

    private final CategoryDAO categoryDAO = new CategoryDAOImpl();
    private final ResultDAO resultDAO = new ResultDAOImpl();
    private final BadgeDAO badgeDAO = new BadgeDAOImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        request.setAttribute("categories", categoryDAO.getAllCategories());
        request.setAttribute("pastResults", resultDAO.getResultsByUser(user.getId()));
        request.setAttribute("myBadges", badgeDAO.getBadgesForUser(user.getId()));

        request.getRequestDispatcher("/student/categories.jsp").forward(request, response);
    }
}
