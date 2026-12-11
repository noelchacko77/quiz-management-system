package com.quizapp.servlet;

import com.quizapp.dao.ResultDAO;
import com.quizapp.dao.impl.ResultDAOImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/admin/results")
public class ViewResultsServlet extends HttpServlet {

    private final ResultDAO resultDAO = new ResultDAOImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setAttribute("results", resultDAO.getAllResults());
        request.getRequestDispatcher("/admin/view-results.jsp").forward(request, response);
    }
}
