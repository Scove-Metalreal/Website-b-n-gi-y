package com.student.project.service;

import java.util.List;

import com.student.project.dao.CategoryDAO;
import com.student.project.dao.ICategoryDAO;
import com.student.project.model.Category;

public class CategoryService implements ICategoryService {
	 private ICategoryDAO categoryDAO = new CategoryDAO();
	
	 @Override
	 public List<Category> getAllCategories() {
	     return categoryDAO.findAll();
	 }
	 @Override
	 public Category findById(Long id) {
	     return categoryDAO.findById(id);
	 }
}
