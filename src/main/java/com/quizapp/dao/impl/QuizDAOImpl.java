package com.quizapp.dao.impl;

import com.quizapp.dao.QuizDAO;
import com.quizapp.model.Question;
import com.quizapp.model.Quiz;
import com.quizapp.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class QuizDAOImpl implements QuizDAO {

    @Override
    public List<Quiz> getAllQuizzes() {
        List<Quiz> quizzes = new ArrayList<>();
        String sql = "SELECT q.*, c.name AS category_name, "
                + "(SELECT COUNT(*) FROM quiz_questions qq WHERE qq.quiz_id = q.id) AS question_count "
                + "FROM quizzes q JOIN categories c ON q.category_id = c.id "
                + "ORDER BY q.id";

        try (Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql);
                ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                quizzes.add(mapRow(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return quizzes;
    }

    @Override
    public List<Quiz> getQuizzesByCategory(int categoryId) {
        List<Quiz> quizzes = new ArrayList<>();
        String sql = "SELECT q.*, c.name AS category_name, "
                + "(SELECT COUNT(*) FROM quiz_questions qq WHERE qq.quiz_id = q.id) AS question_count "
                + "FROM quizzes q JOIN categories c ON q.category_id = c.id "
                + "WHERE q.category_id = ? ORDER BY q.id";

        try (Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, categoryId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    quizzes.add(mapRow(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return quizzes;
    }

    @Override
    public Quiz getQuizById(int id) {
        String sql = "SELECT q.*, c.name AS category_name, "
                + "(SELECT COUNT(*) FROM quiz_questions qq WHERE qq.quiz_id = q.id) AS question_count "
                + "FROM quizzes q JOIN categories c ON q.category_id = c.id "
                + "WHERE q.id = ?";

        try (Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapRow(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    @Override
    public List<Question> getQuestionsForQuiz(int quizId) {
        List<Question> questions = new ArrayList<>();
        String sql = "SELECT ques.* FROM questions ques "
                + "JOIN quiz_questions qq ON ques.id = qq.question_id "
                + "WHERE qq.quiz_id = ? ORDER BY RAND()";

        try (Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, quizId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Question q = new Question();
                    q.setId(rs.getInt("id"));
                    q.setCategoryId(rs.getInt("category_id"));
                    q.setQuestionText(rs.getString("question_text"));
                    q.setOptionA(rs.getString("option_a"));
                    q.setOptionB(rs.getString("option_b"));
                    q.setOptionC(rs.getString("option_c"));
                    q.setOptionD(rs.getString("option_d"));
                    q.setCorrectOption(rs.getString("correct_option"));
                    questions.add(q);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return questions;
    }

    @Override
    public List<Integer> getQuestionIdsForQuiz(int quizId) {
        List<Integer> ids = new ArrayList<>();
        String sql = "SELECT question_id FROM quiz_questions WHERE quiz_id = ?";

        try (Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, quizId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    ids.add(rs.getInt("question_id"));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
                        try (ResultSet keys = ps.getGeneratedKeys()) {
}
        return ids;
    }

    @Override
    public boolean addQuiz(Quiz quiz, List<Integer> questionIds) {
        String insertQuiz = "INSERT INTO quizzes (title, category_id, duration_minutes, description) VALUES (?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection()) {
            con.setAutoCommit(false);
            int newQuizId;

            try (PreparedStatement ps = con.prepareStatement(insertQuiz, Statement.RETURN_GENERATED_KEYS)) {
                ps.setString(1, quiz.getTitle());
                ps.setInt(2, quiz.getCategoryId());
                ps.setInt(3, quiz.getDurationMinutes());
                ps.setString(4, quiz.getDescription());
                ps.executeUpdate();

                    if (!keys.next()) {
                        con.rollback();
                        return false;
                    }
                    newQuizId = keys.getInt(1);
                }
            }

            linkQuestions(con, newQuizId, questionIds);
            con.commit();
            return true;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public boolean updateQuiz(Quiz quiz, List<Integer> questionIds) {
        String updateQuiz = "UPDATE quizzes SET title=?, category_id=?, duration_minutes=?, description=? WHERE id=?";
        String deleteLinks = "DELETE FROM quiz_questions WHERE quiz_id = ?";

        try (Connection con = DBConnection.getConnection()) {
            con.setAutoCommit(false);

            try (PreparedStatement ps = con.prepareStatement(updateQuiz)) {
                ps.setString(1, quiz.getTitle());
                ps.setInt(2, quiz.getCategoryId());
                ps.setInt(3, quiz.getDurationMinutes());
                ps.setString(4, quiz.getDescription());
                ps.setInt(5, quiz.getId());
                ps.executeUpdate();
            }

            try (PreparedStatement ps = con.prepareStatement(deleteLinks)) {
                ps.setInt(1, quiz.getId());
                ps.executeUpdate();
            }

            linkQuestions(con, quiz.getId(), questionIds);
            con.commit();
            return true;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public boolean deleteQuiz(int quizId) {
        String sql = "DELETE FROM quizzes WHERE id = ?";
        try (Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, quizId);
            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    private void linkQuestions(Connection con, int quizId, List<Integer> questionIds) throws SQLException {
        if (questionIds == null || questionIds.isEmpty()) {
            return;
        }
        String sql = "INSERT INTO quiz_questions (quiz_id, question_id) VALUES (?, ?)";
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            for (Integer questionId : questionIds) {
                ps.setInt(1, quizId);
                ps.setInt(2, questionId);
                ps.addBatch();
            }
            ps.executeBatch();
        }
    }

    private Quiz mapRow(ResultSet rs) throws SQLException {
        Quiz q = new Quiz();
        q.setId(rs.getInt("id"));
        q.setTitle(rs.getString("title"));
        q.setCategoryId(rs.getInt("category_id"));
        q.setCategoryName(rs.getString("category_name"));
        q.setDurationMinutes(rs.getInt("duration_minutes"));
        q.setDescription(rs.getString("description"));
        q.setQuestionCount(rs.getInt("question_count"));
        return q;
    }
}
