package com.student.project.dao;

import java.util.List;

import com.student.project.model.Brand;

public interface IBrandDAO {
	List<Brand> findAll();
	Brand findById(Long id);
}
