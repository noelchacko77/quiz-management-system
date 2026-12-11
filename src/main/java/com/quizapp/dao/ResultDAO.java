package com.quizapp.dao;

import com.quizapp.model.Result;
import java.util.List;

public interface ResultDAO {

    boolean saveResult(Result result);

    List<Result> getResultsByUser(int userId);

    List<Result> getAllResults();
}
