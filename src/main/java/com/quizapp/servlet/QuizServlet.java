package com.quizapp.servlet;

import com.quizapp.dao.QuestionDAO;
import com.quizapp.dao.QuizDAO;
import com.quizapp.dao.impl.QuestionDAOImpl;
import com.quizapp.dao.impl.QuizDAOImpl;
import com.quizapp.model.Question;
import com.quizapp.model.Quiz;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

@WebServlet("/student/quiz")
public class QuizServlet extends HttpServlet {

    private final QuizDAO quizDAO = new QuizDAOImpl();
    private final QuestionDAO questionDAO = new QuestionDAOImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int quizId;
        try {
            quizId = Integer.parseInt(request.getParameter("quizId"));
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/student/categories");
            return;
        }

        Quiz quiz = quizDAO.getQuizById(quizId);
        List<Question> questions = quizDAO.getQuestionsForQuiz(quizId);

        if (quiz == null || questions.isEmpty()) {
            request.setAttribute("error", "This quiz has no questions yet.");
            request.getRequestDispatcher("/student/categories.jsp").forward(request, response);
            return;
        }

        HttpSession session = request.getSession();
        session.setAttribute("activeQuestions", questions);
        session.setAttribute("activeQuizId", quizId);

        request.setAttribute("quiz", quiz);
        request.setAttribute("questions", questions);
        request.setAttribute("timeLimitSeconds", quiz.getDurationMinutes() * 60);

        request.getRequestDispatcher("/student/quiz.jsp").forward(request, response);
    }
}
