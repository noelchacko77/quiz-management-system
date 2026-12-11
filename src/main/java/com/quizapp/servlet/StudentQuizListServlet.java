package com.quizapp.servlet;

import com.quizapp.dao.CategoryDAO;
import com.quizapp.dao.QuizDAO;
import com.quizapp.dao.impl.CategoryDAOImpl;
import com.quizapp.dao.impl.QuizDAOImpl;
import com.quizapp.model.Category;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/student/quizzes")
public class StudentQuizListServlet extends HttpServlet {

    private final QuizDAO quizDAO = new QuizDAOImpl();
    private final CategoryDAO categoryDAO = new CategoryDAOImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int categoryId;
        try {
            categoryId = Integer.parseInt(request.getParameter("categoryId"));
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/student/categories");
            return;
        }

        Category category = categoryDAO.getCategoryById(categoryId);
        if (category == null) {
            response.sendRedirect(request.getContextPath() + "/student/categories");
            return;
        }

        request.setAttribute("category", category);
        request.setAttribute("quizzes", quizDAO.getQuizzesByCategory(categoryId));

        request.getRequestDispatcher("/student/quizzes.jsp").forward(request, response);
    }
}
