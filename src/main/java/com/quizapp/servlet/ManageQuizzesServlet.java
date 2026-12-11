package com.quizapp.servlet;

import com.quizapp.dao.CategoryDAO;
import com.quizapp.dao.QuestionDAO;
import com.quizapp.dao.QuizDAO;
import com.quizapp.dao.impl.CategoryDAOImpl;
import com.quizapp.dao.impl.QuestionDAOImpl;
import com.quizapp.dao.impl.QuizDAOImpl;
import com.quizapp.model.Quiz;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/admin/quizzes")
public class ManageQuizzesServlet extends HttpServlet {

    private final QuizDAO quizDAO = new QuizDAOImpl();
    private final CategoryDAO categoryDAO = new CategoryDAOImpl();
    private final QuestionDAO questionDAO = new QuestionDAOImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setAttribute("categories", categoryDAO.getAllCategories());
        request.setAttribute("allQuestions", questionDAO.getAllQuestions());
        request.setAttribute("quizzes", quizDAO.getAllQuizzes());

        String editId = request.getParameter("edit");
        if (editId != null) {
            try {
                int id = Integer.parseInt(editId);
                Quiz quiz = quizDAO.getQuizById(id);
                request.setAttribute("editQuiz", quiz);
                request.setAttribute("selectedQuestionIds", quizDAO.getQuestionIdsForQuiz(id));
            } catch (NumberFormatException ignored) {
               
            }
        }

        request.getRequestDispatcher("/admin/manage-quizzes.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("delete".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            quizDAO.deleteQuiz(id);

        } else if ("add".equals(action) || "update".equals(action)) {
            Quiz quiz = new Quiz();
            if ("update".equals(action)) {
                quiz.setId(Integer.parseInt(request.getParameter("id")));
            }
            quiz.setTitle(request.getParameter("title"));
            quiz.setCategoryId(Integer.parseInt(request.getParameter("categoryId")));
            quiz.setDurationMinutes(Integer.parseInt(request.getParameter("durationMinutes")));
            quiz.setDescription(request.getParameter("description"));

            String[] selected = request.getParameterValues("questionIds");
            List<Integer> questionIds = new ArrayList<>();
            if (selected != null) {
                for (String s : selected) {
                    questionIds.add(Integer.parseInt(s));
                }
            }

            if ("add".equals(action)) {
                quizDAO.addQuiz(quiz, questionIds);
            } else {
                quizDAO.updateQuiz(quiz, questionIds);
            }
        }

        response.sendRedirect(request.getContextPath() + "/admin/quizzes");
    }
}
