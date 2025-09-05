package com.student.project.service;

import java.util.List;

import com.student.project.dao.BrandDAO;
import com.student.project.dao.IBrandDAO;
import com.student.project.model.Brand;

public class BrandService implements IBrandService {
    private IBrandDAO brandDAO = new BrandDAO();

    @Override
    public List<Brand> getAllBrands() {
        return brandDAO.findAll();
    }
    
    @Override
    public Brand findById(Long id) {
        return brandDAO.findById(id);
    }

}