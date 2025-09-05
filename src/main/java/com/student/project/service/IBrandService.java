package com.student.project.service;

import java.util.List;

import com.student.project.model.Brand;

public interface IBrandService {
	List<Brand> getAllBrands();
	Brand findById(Long id);
}
