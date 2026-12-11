package com.quizapp.servlet;

import com.quizapp.dao.BadgeDAO;
import com.quizapp.dao.QuizDAO;
import com.quizapp.dao.ResultDAO;
import com.quizapp.dao.impl.BadgeDAOImpl;
import com.quizapp.dao.impl.QuizDAOImpl;
import com.quizapp.dao.impl.ResultDAOImpl;
import com.quizapp.model.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/student/submit")
public class SubmitQuizServlet extends HttpServlet {

    private final ResultDAO resultDAO = new ResultDAOImpl();
    private final QuizDAO quizDAO = new QuizDAOImpl();
    private final BadgeDAO badgeDAO = new BadgeDAOImpl();

    @SuppressWarnings("unchecked")
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        List<Question> questions = (List<Question>) session.getAttribute("activeQuestions");
        Integer quizId = (Integer) session.getAttribute("activeQuizId");

        if (questions == null || quizId == null) {
            response.sendRedirect(request.getContextPath() + "/student/categories");
            return;
        }

        int score = 0;
        List<String[]> review = new ArrayList<>();

        for (Question q : questions) {
            String submitted = request.getParameter("q_" + q.getId());
            boolean correct = q.isCorrect(submitted);
            if (correct) {
                score++;
            }
            review.add(new String[] {
                    q.getQuestionText(),
                    submitted == null ? "Not answered" : submitted,
                    q.getCorrectOption(),
                    String.valueOf(correct)
            });
        }

        Result result = new Result(user.getId(), quizId, score, questions.size());
        resultDAO.saveResult(result);

        Quiz quiz = quizDAO.getQuizById(quizId);

        double percentage = questions.isEmpty() ? 0 : Math.round((score * 10000.0) / questions.size()) / 100.0;
        List<Badge> eligibleBadges = badgeDAO.getEligibleBadges(percentage);
        List<Badge> newlyEarned = new ArrayList<>();
        for (Badge badge : eligibleBadges) {
            if (badgeDAO.awardBadgeIfNew(user.getId(), badge.getId(), quizId)) {
                newlyEarned.add(badge);
            }
        }

        session.removeAttribute("activeQuestions");
        session.removeAttribute("activeQuizId");

        request.setAttribute("score", score);
        request.setAttribute("total", questions.size());
        request.setAttribute("quiz", quiz);
        request.setAttribute("review", review);
        request.setAttribute("newlyEarnedBadges", newlyEarned);

        request.getRequestDispatcher("/student/result.jsp").forward(request, response);
    }
}
