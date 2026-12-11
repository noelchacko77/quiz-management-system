package com.quizapp.servlet;

import com.quizapp.dao.CategoryDAO;
import com.quizapp.dao.QuestionDAO;
import com.quizapp.dao.impl.CategoryDAOImpl;
import com.quizapp.dao.impl.QuestionDAOImpl;
import com.quizapp.model.Question;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/admin/questions")
public class ManageQuestionsServlet extends HttpServlet {

    private final QuestionDAO questionDAO = new QuestionDAOImpl();
    private final CategoryDAO categoryDAO = new CategoryDAOImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setAttribute("categories", categoryDAO.getAllCategories());
        request.setAttribute("questions", questionDAO.getAllQuestions());

        String editId = request.getParameter("edit");
        if (editId != null) {
            try {
                Question q = questionDAO.getQuestionById(Integer.parseInt(editId));
                request.setAttribute("editQuestion", q);
            } catch (NumberFormatException ignored) {

            }
        }

        request.getRequestDispatcher("/admin/manage-questions.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("delete".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            questionDAO.deleteQuestion(id);

        } else if ("add".equals(action) || "update".equals(action)) {
            Question q = new Question();
            if ("update".equals(action)) {
                q.setId(Integer.parseInt(request.getParameter("id")));
            }
            q.setCategoryId(Integer.parseInt(request.getParameter("categoryId")));
            q.setQuestionText(request.getParameter("questionText"));
            q.setOptionA(request.getParameter("optionA"));
            q.setOptionB(request.getParameter("optionB"));
            q.setOptionC(request.getParameter("optionC"));
            q.setOptionD(request.getParameter("optionD"));
            q.setCorrectOption(request.getParameter("correctOption"));

            if ("add".equals(action)) {
                questionDAO.addQuestion(q);
            } else {
                questionDAO.updateQuestion(q);
            }
        }

        response.sendRedirect(request.getContextPath() + "/admin/questions");
    }
}
