package com.quizapp.servlet;

import com.quizapp.dao.*;
import com.quizapp.dao.impl.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/admin/dashboard")
public class AdminDashboardServlet extends HttpServlet {

    private final CategoryDAO categoryDAO = new CategoryDAOImpl();
    private final QuestionDAO questionDAO = new QuestionDAOImpl();
    private final QuizDAO quizDAO = new QuizDAOImpl();
    private final BadgeDAO badgeDAO = new BadgeDAOImpl();
    private final ResultDAO resultDAO = new ResultDAOImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setAttribute("categoryCount", categoryDAO.getAllCategories().size());
        request.setAttribute("questionCount", questionDAO.getAllQuestions().size());
        request.setAttribute("quizCount", quizDAO.getAllQuizzes().size());
        request.setAttribute("badgeCount", badgeDAO.getAllBadges().size());
        request.setAttribute("attemptCount", resultDAO.getAllResults().size());

        request.getRequestDispatcher("/admin/dashboard.jsp").forward(request, response);
    }
}
