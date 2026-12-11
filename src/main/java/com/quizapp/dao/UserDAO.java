package com.quizapp.dao;

import com.quizapp.model.User;

public interface UserDAO {

    boolean register(User user);

    User login(String email, String password);

    boolean emailExists(String email);
}
