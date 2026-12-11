package com.quizapp.dao;

import com.quizapp.model.Category;
import java.util.List;

public interface CategoryDAO {

    List<Category> getAllCategories();

    Category getCategoryById(int id);
}
