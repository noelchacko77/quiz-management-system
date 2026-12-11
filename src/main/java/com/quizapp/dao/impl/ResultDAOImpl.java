package com.quizapp.dao.impl;

import com.quizapp.dao.ResultDAO;
import com.quizapp.model.Result;
import com.quizapp.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ResultDAOImpl implements ResultDAO {

    @Override
    public boolean saveResult(Result result) {
        String sql = "INSERT INTO results (user_id, quiz_id, score, total_questions) VALUES (?, ?, ?, ?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, result.getUserId());
            ps.setInt(2, result.getQuizId());
            ps.setInt(3, result.getScore());
            ps.setInt(4, result.getTotalQuestions());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public List<Result> getResultsByUser(int userId) {
        List<Result> results = new ArrayList<>();
        String sql = "SELECT r.*, q.title AS quiz_title, c.name AS category_name "
                + "FROM results r "
                + "JOIN quizzes q ON r.quiz_id = q.id "
                + "JOIN categories c ON q.category_id = c.id "
                + "WHERE r.user_id = ? ORDER BY r.attempted_on DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    results.add(mapRow(rs, false));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return results;
    }

    @Override
    public List<Result> getAllResults() {
        List<Result> results = new ArrayList<>();
        String sql = "SELECT r.*, q.title AS quiz_title, c.name AS category_name, u.name AS user_name "
                + "FROM results r "
                + "JOIN quizzes q ON r.quiz_id = q.id "
                + "JOIN categories c ON q.category_id = c.id "
                + "JOIN users u ON r.user_id = u.id "
                + "ORDER BY r.attempted_on DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                results.add(mapRow(rs, true));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return results;
    }

    private Result mapRow(ResultSet rs, boolean includeUserName) throws SQLException {
        Result r = new Result();
        r.setId(rs.getInt("id"));
        r.setUserId(rs.getInt("user_id"));
        r.setQuizId(rs.getInt("quiz_id"));
        r.setQuizTitle(rs.getString("quiz_title"));
        r.setCategoryName(rs.getString("category_name"));
        r.setScore(rs.getInt("score"));
        r.setTotalQuestions(rs.getInt("total_questions"));
        r.setAttemptedOn(rs.getTimestamp("attempted_on"));
        if (includeUserName) {
            r.setUserName(rs.getString("user_name"));
        }
        return r;
    }
}
