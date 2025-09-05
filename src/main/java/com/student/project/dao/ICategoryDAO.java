package com.student.project.dao;

import java.util.List;

import com.student.project.model.Category;

public interface ICategoryDAO {
    List<Category> findAll();
    Category findById(Long id);
}