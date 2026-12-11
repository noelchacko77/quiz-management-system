package com.quizapp.dao;

import com.quizapp.model.Question;
import java.util.List;

public interface QuestionDAO {

    List<Question> getQuestionsByCategory(int categoryId);

    List<Question> getAllQuestions();

    boolean addQuestion(Question question);

    boolean updateQuestion(Question question);

    boolean deleteQuestion(int questionId);

    Question getQuestionById(int id);
}
