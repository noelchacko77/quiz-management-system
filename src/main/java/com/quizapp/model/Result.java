package com.quizapp.model;

import java.sql.Timestamp;

public class Result {

    private int id;
    private int userId;
    private String userName;
    private int quizId;
    private String quizTitle;
    private String categoryName;
    private int score;
    private int totalQuestions;
    private Timestamp attemptedOn;

    public Result() {
    }

    public Result(int userId, int quizId, int score, int totalQuestions) {
        this.userId = userId;
        this.quizId = quizId;
        this.score = score;
        this.totalQuestions = totalQuestions;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public String getUserName() {
        return userName;
    }

    public void setUserName(String userName) {
        this.userName = userName;
    }

    public int getQuizId() {
        return quizId;
    }

    public void setQuizId(int quizId) {
        this.quizId = quizId;
    }

    public String getQuizTitle() {
        return quizTitle;
    }

    public void setQuizTitle(String quizTitle) {
        this.quizTitle = quizTitle;
    }

    public String getCategoryName() {
        return categoryName;
    }

    public void setCategoryName(String categoryName) {
        this.categoryName = categoryName;
    }

    public int getScore() {
        return score;
    }

    public void setScore(int score) {
        this.score = score;
    }

    public int getTotalQuestions() {
        return totalQuestions;
    }

    public void setTotalQuestions(int totalQuestions) {
        this.totalQuestions = totalQuestions;
    }

    public Timestamp getAttemptedOn() {
        return attemptedOn;
    }

    public void setAttemptedOn(Timestamp attemptedOn) {
        this.attemptedOn = attemptedOn;
    }

    public double getPercentage() {
        if (totalQuestions == 0)
            return 0;
        return Math.round((score * 10000.0) / totalQuestions) / 100.0;
    }
}
