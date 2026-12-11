package com.quizapp.dao;

import com.quizapp.model.Question;
import com.quizapp.model.Quiz;
import java.util.List;

public interface QuizDAO {

    List<Quiz> getAllQuizzes();

    List<Quiz> getQuizzesByCategory(int categoryId);

    Quiz getQuizById(int id);

    List<Question> getQuestionsForQuiz(int quizId);

    List<Integer> getQuestionIdsForQuiz(int quizId);

    boolean addQuiz(Quiz quiz, List<Integer> questionIds);

    boolean updateQuiz(Quiz quiz, List<Integer> questionIds);

    boolean deleteQuiz(int quizId);
}
