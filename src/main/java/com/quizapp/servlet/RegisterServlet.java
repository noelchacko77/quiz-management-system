package com.quizapp.servlet;

import com.quizapp.dao.UserDAO;
import com.quizapp.dao.impl.UserDAOImpl;
import com.quizapp.model.User;
import com.quizapp.util.XMLUserStorage;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private final UserDAO userDAO = new UserDAOImpl();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");

        String validationError = User.validate(name, email, password);
        if (validationError != null) {
            request.setAttribute("error", validationError);
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }

        if (userDAO.emailExists(email)) {
            request.setAttribute("error", "An account with this email already exists.");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }

        User newUser = new User(name.trim(), email.trim(), password, "STUDENT");
        boolean success = userDAO.register(newUser);

       if (success) {

    XMLUserStorage.saveUser(newUser, confirmPassword);

    request.setAttribute(
            "message",
            "Registration successful. Please log in."
    );

    request.getRequestDispatcher("/login.jsp")
            .forward(request, response);

} else {

    request.setAttribute(
            "error",
            "Something went wrong. Please try again."
    );

    request.getRequestDispatcher("/register.jsp")
            .forward(request, response);
}
    }
}
