package com.student.project.dao;

import java.util.List;

import org.hibernate.Session;

import com.student.project.config.HibernateUtil;
import com.student.project.model.Brand;

public class BrandDAO implements IBrandDAO {
    @Override
    public List<Brand> findAll() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery("FROM Brand", Brand.class).getResultList();
        }
    }
    
    @Override
    public Brand findById(Long id) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.get(Brand.class, id);
        }
    }
}