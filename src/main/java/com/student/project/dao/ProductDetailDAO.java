// File: src/main/java/com/student/project/dao/ProductDetailDAO.java
package com.student.project.dao;

import com.student.project.config.HibernateUtil;
import com.student.project.model.ProductDetail;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

import java.util.List;

public class ProductDetailDAO implements IProductDetailDAO {
    
    private SessionFactory sessionFactory = HibernateUtil.getSessionFactory();

    @Override
    public ProductDetail findById(Long id) {
        Transaction tx = null;
        try (Session session = sessionFactory.openSession()) {
            tx = session.beginTransaction();
            ProductDetail productDetail = session.get(ProductDetail.class, id);
            tx.commit();
            return productDetail;
        } catch (Exception e) {
            if (tx != null) {
                tx.rollback();
            }
            throw e;
        }
    }

    @Override
    public List<ProductDetail> findByProductId(Long productId) {
        Transaction tx = null;
        try (Session session = sessionFactory.openSession()) {
            tx = session.beginTransaction();
            Query<ProductDetail> query = session.createQuery(
                "SELECT pd FROM ProductDetail pd WHERE pd.product.id = :productId", 
                ProductDetail.class);
            query.setParameter("productId", productId);
            List<ProductDetail> results = query.getResultList();
            tx.commit();
            return results;
        } catch (Exception e) {
            if (tx != null) {
                tx.rollback();
            }
            throw e;
        }
    }

    @Override
    public ProductDetail findByProductIdAndSizeAndColor(Long productId, int size, String color) {
        Transaction tx = null;
        try (Session session = sessionFactory.openSession()) {
            tx = session.beginTransaction();
            Query<ProductDetail> query = session.createQuery(
                "SELECT pd FROM ProductDetail pd WHERE pd.product.id = :productId AND pd.size = :size AND pd.color = :color", 
                ProductDetail.class);
            query.setParameter("productId", productId);
            query.setParameter("size", size);
            query.setParameter("color", color);
            List<ProductDetail> results = query.getResultList();
            tx.commit();
            return results.isEmpty() ? null : results.get(0);
        } catch (Exception e) {
            if (tx != null) {
                tx.rollback();
            }
            throw e;
        }
    }

    @Override
    public ProductDetail create(ProductDetail productDetail) {
        Transaction tx = null;
        try (Session session = sessionFactory.openSession()) {
            tx = session.beginTransaction();
            session.persist(productDetail);
            tx.commit();
            return productDetail;
        } catch (Exception e) {
            if (tx != null) {
                tx.rollback();
            }
            throw e;
        }
    }

    @Override
    public ProductDetail update(ProductDetail productDetail) {
        Transaction tx = null;
        try (Session session = sessionFactory.openSession()) {
            tx = session.beginTransaction();
            ProductDetail updated = (ProductDetail) session.merge(productDetail);
            tx.commit();
            return updated;
        } catch (Exception e) {
            if (tx != null) {
                tx.rollback();
            }
            throw e;
        }
    }

    @Override
    public void delete(Long id) {
        Transaction tx = null;
        try (Session session = sessionFactory.openSession()) {
            tx = session.beginTransaction();
            ProductDetail productDetail = session.get(ProductDetail.class, id);
            if (productDetail != null) {
                session.remove(productDetail);
            }
            tx.commit();
        } catch (Exception e) {
            if (tx != null) {
                tx.rollback();
            }
            throw e;
        }
    }

    @Override
    public boolean updateQuantity(Long productDetailId, int newQuantity) {
        Transaction tx = null;
        try (Session session = sessionFactory.openSession()) {
            tx = session.beginTransaction();
            ProductDetail productDetail = session.get(ProductDetail.class, productDetailId);
            if (productDetail != null) {
                productDetail.setQuantity(newQuantity);
                session.merge(productDetail);
                tx.commit();
                return true;
            }
            tx.rollback();
            return false;
        } catch (Exception e) {
            if (tx != null) {
                tx.rollback();
            }
            return false;
        }
    }

    @Override
    public boolean decreaseQuantity(Long productDetailId, int quantity) {
        Transaction tx = null;
        try (Session session = sessionFactory.openSession()) {
            tx = session.beginTransaction();
            ProductDetail productDetail = session.get(ProductDetail.class, productDetailId);
            if (productDetail != null && productDetail.getQuantity() >= quantity) {
                productDetail.setQuantity(productDetail.getQuantity() - quantity);
                session.merge(productDetail);
                tx.commit();
                return true;
            }
            tx.rollback();
            return false;
        } catch (Exception e) {
            if (tx != null) {
                tx.rollback();
            }
            return false;
        }
    }
}