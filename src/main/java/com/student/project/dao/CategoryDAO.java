package com.student.project.dao;

import java.util.List;

import org.hibernate.Session;

import com.student.project.config.HibernateUtil;
import com.student.project.model.Category;

public class CategoryDAO implements ICategoryDAO {
	 @Override
	 public List<Category> findAll() {
	     try (Session session = HibernateUtil.getSessionFactory().openSession()) {
	         return session.createQuery("FROM Category", Category.class).getResultList();
	     }
	 }
	 
	 @Override
	 public Category findById(Long id) {
	     try (Session session = HibernateUtil.getSessionFactory().openSession()) {
	         return session.get(Category.class, id);
	     }
	 }
}
