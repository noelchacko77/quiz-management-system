package com.quizapp.dao.impl;

import com.quizapp.dao.BadgeDAO;
import com.quizapp.model.Badge;
import com.quizapp.model.UserBadge;
import com.quizapp.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class BadgeDAOImpl implements BadgeDAO {

    @Override
    public List<Badge> getAllBadges() {
        List<Badge> badges = new ArrayList<>();
        String sql = "SELECT * FROM badges ORDER BY min_percentage";

        try (Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql);
                ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                badges.add(mapRow(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return badges;
    }

    @Override
    public Badge getBadgeById(int id) {
        String sql = "SELECT * FROM badges WHERE id = ?";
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
    public boolean addBadge(Badge badge) {
        String sql = "INSERT INTO badges (name, description, icon, min_percentage) VALUES (?, ?, ?, ?)";
        try (Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, badge.getName());
            ps.setString(2, badge.getDescription());
            ps.setString(3, badge.getIcon());
            ps.setInt(4, badge.getMinPercentage());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public boolean updateBadge(Badge badge) {
        String sql = "UPDATE badges SET name=?, description=?, icon=?, min_percentage=? WHERE id=?";
        try (Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, badge.getName());
            ps.setString(2, badge.getDescription());
            ps.setString(3, badge.getIcon());
            ps.setInt(4, badge.getMinPercentage());
            ps.setInt(5, badge.getId());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public boolean deleteBadge(int id) {
        String sql = "DELETE FROM badges WHERE id = ?";
        try (Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);
            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public List<Badge> getEligibleBadges(double percentage) {
        List<Badge> badges = new ArrayList<>();
        String sql = "SELECT * FROM badges WHERE min_percentage <= ? ORDER BY min_percentage DESC";

        try (Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setDouble(1, percentage);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    badges.add(mapRow(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return badges;
    }

    @Override
    public boolean awardBadgeIfNew(int userId, int badgeId, int quizId) {
        String checkSql = "SELECT id FROM user_badges WHERE user_id = ? AND badge_id = ?";
        String insertSql = "INSERT INTO user_badges (user_id, badge_id, quiz_id) VALUES (?, ?, ?)";

        try (Connection con = DBConnection.getConnection()) {

            try (PreparedStatement checkPs = con.prepareStatement(checkSql)) {
                checkPs.setInt(1, userId);
                checkPs.setInt(2, badgeId);
                try (ResultSet rs = checkPs.executeQuery()) {
                    if (rs.next()) {
                        return false;
                    }
                }
            }

            try (PreparedStatement insertPs = con.prepareStatement(insertSql)) {
                insertPs.setInt(1, userId);
                insertPs.setInt(2, badgeId);
                insertPs.setInt(3, quizId);
                return insertPs.executeUpdate() > 0;
            }

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public List<UserBadge> getBadgesForUser(int userId) {
        List<UserBadge> earned = new ArrayList<>();
        String sql = "SELECT ub.*, b.name AS badge_name, b.icon AS badge_icon, "
                + "b.description AS badge_description, q.title AS quiz_title "
                + "FROM user_badges ub "
                + "JOIN badges b ON ub.badge_id = b.id "
                + "JOIN quizzes q ON ub.quiz_id = q.id "
                + "WHERE ub.user_id = ? ORDER BY ub.earned_on DESC";

        try (Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    UserBadge ub = new UserBadge();
                    ub.setId(rs.getInt("id"));
                    ub.setUserId(rs.getInt("user_id"));
                    ub.setBadgeId(rs.getInt("badge_id"));
                    ub.setQuizId(rs.getInt("quiz_id"));
                    ub.setEarnedOn(rs.getTimestamp("earned_on"));
                    ub.setBadgeName(rs.getString("badge_name"));
                    ub.setBadgeIcon(rs.getString("badge_icon"));
                    ub.setBadgeDescription(rs.getString("badge_description"));
                    ub.setQuizTitle(rs.getString("quiz_title"));
                    earned.add(ub);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return earned;
    }

    private Badge mapRow(ResultSet rs) throws SQLException {
        Badge b = new Badge();
        b.setId(rs.getInt("id"));
        b.setName(rs.getString("name"));
        b.setDescription(rs.getString("description"));
        b.setIcon(rs.getString("icon"));
        b.setMinPercentage(rs.getInt("min_percentage"));
        return b;
    }
}
