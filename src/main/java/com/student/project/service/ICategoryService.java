package com.student.project.service;

import java.util.List;

import com.student.project.model.Category;

public interface ICategoryService {
    List<Category> getAllCategories();
    Category findById(Long id);
}
