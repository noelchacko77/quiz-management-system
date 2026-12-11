package com.quizapp.dao;

import com.quizapp.model.Badge;
import com.quizapp.model.UserBadge;
import java.util.List;

public interface BadgeDAO {

    List<Badge> getAllBadges();

    Badge getBadgeById(int id);

    boolean addBadge(Badge badge);

    boolean updateBadge(Badge badge);

    boolean deleteBadge(int id);

    List<Badge> getEligibleBadges(double percentage);

    boolean awardBadgeIfNew(int userId, int badgeId, int quizId);

    List<UserBadge> getBadgesForUser(int userId);
}
