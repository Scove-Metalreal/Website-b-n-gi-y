package com.student.project.dao;

import java.util.Collections;
import java.util.List;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

import com.student.project.config.HibernateUtil;
import com.student.project.model.Product;
import com.student.project.model.ProductDetail;

public class ProductDAO implements IProductDAO {

    @Override
    public List<Product> findLatestProducts(int limit) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            // Sử dụng HQL để lấy các sản phẩm, sắp xếp theo ngày tạo mới nhất
            String hql = "FROM Product p ORDER BY p.createdAt DESC";
            List<Product> products = session.createQuery(hql, Product.class)
                                            .setMaxResults(limit) // Giới hạn số lượng kết quả
                                            .getResultList();
            
            System.out.println("DAO: Found " + products.size() + " products.");
            
            return products;
        } catch (Exception e) {
            e.printStackTrace();
            // Trả về một danh sách rỗng nếu có lỗi
            return Collections.emptyList();
        }
    }
    
    
    @Override
    public Product findById(long id) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            // Phương thức get() của Hibernate là cách đơn giản và hiệu quả nhất để lấy một đối tượng bằng khóa chính.
            return session.get(Product.class, id);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
    
    
    @Override
    public ProductDetail findFirstDetailByProductId(Long productId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            String hql = "FROM ProductDetail pd WHERE pd.product.id = :productId";
            List<ProductDetail> details = session.createQuery(hql, ProductDetail.class)
                                                .setParameter("productId", productId)
                                                .setMaxResults(1) // Chỉ lấy 1 kết quả
                                                .getResultList();
            return details.isEmpty() ? null : details.get(0);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
    
    
    @Override
    public List<Product> findAll(int pageNumber, int pageSize) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            String hql = "FROM Product";
            return session.createQuery(hql, Product.class)
                          .setFirstResult((pageNumber - 1) * pageSize) // Vị trí bắt đầu
                          .setMaxResults(pageSize) // Số lượng kết quả
                          .getResultList();
        } catch (Exception e) {
            e.printStackTrace();
            return Collections.emptyList();
        }
    }

    @Override
    public long countAll() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            String hql = "SELECT COUNT(p.id) FROM Product p";
            return session.createQuery(hql, Long.class).uniqueResult();
        } catch (Exception e) {
            e.printStackTrace();
            return 0;
        }
    }
    
    @Override
    public void insert(Product product) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.persist(product);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            e.printStackTrace();
        }
    }
    
    
    @Override
    public List<Product> search(String keyword, Long brandId, String status, int pageNumber, int pageSize) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            StringBuilder hql = new StringBuilder("FROM Product p WHERE p.isDeleted = false");
            
            if (keyword != null && !keyword.isEmpty()) {
                hql.append(" AND LOWER(p.name) LIKE :keyword");
            }
            if (brandId != null && brandId > 0) {
                hql.append(" AND p.brand.id = :brandId");
            }
            if (status != null && !status.isEmpty()) {
                hql.append(" AND p.status = :status");
            }
            
            Query<Product> query = session.createQuery(hql.toString(), Product.class);
            
            if (keyword != null && !keyword.isEmpty()) {
                query.setParameter("keyword", "%" + keyword.toLowerCase() + "%");
            }
            if (brandId != null && brandId > 0) {
                query.setParameter("brandId", brandId);
            }
            if (status != null && !status.isEmpty()) {
                query.setParameter("status", Product.ProductStatus.valueOf(status));
            }

            return query.setFirstResult((pageNumber - 1) * pageSize)
                        .setMaxResults(pageSize)
                        .getResultList();
        }
    }

    @Override
    public long countBySearch(String keyword, Long brandId, String status) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            StringBuilder hql = new StringBuilder("SELECT COUNT(p.id) FROM Product p WHERE p.isDeleted = false");
            
            if (keyword != null && !keyword.isEmpty()) {
                hql.append(" AND LOWER(p.name) LIKE :keyword");
            }
            if (brandId != null && brandId > 0) {
                hql.append(" AND p.brand.id = :brandId");
            }
            if (status != null && !status.isEmpty()) {
                hql.append(" AND p.status = :status");
            }
            
            Query<Long> query = session.createQuery(hql.toString(), Long.class);
            
            if (keyword != null && !keyword.isEmpty()) {
                query.setParameter("keyword", "%" + keyword.toLowerCase() + "%");
            }
            if (brandId != null && brandId > 0) {
                query.setParameter("brandId", brandId);
            }
            if (status != null && !status.isEmpty()) {
                query.setParameter("status", Product.ProductStatus.valueOf(status));
            }
            
            return query.uniqueResult();
        }
    }
    
    @Override
    public void update(Product product) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            product.setUpdatedAt(new java.sql.Timestamp(System.currentTimeMillis()));
            session.merge(product);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) {
                transaction.rollback();
            }
            e.printStackTrace();
        }
    }
    
    
    @Override
    public List<Product> searchProducts(String keyword, Long brandId, Long categoryId, String status, int page, int pageSize) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            StringBuilder hql = new StringBuilder("FROM Product p WHERE 1=1");

            if (keyword != null && !keyword.trim().isEmpty()) {
                hql.append(" AND lower(p.name) LIKE :keyword");
            }
            if (brandId != null) {
                hql.append(" AND p.brand.id = :brandId");
            }
            if (categoryId != null) {
                hql.append(" AND p.category.id = :categoryId");
            }
            if (status != null && !status.trim().isEmpty()) {
                hql.append(" AND p.status = :status");
            }

            Query<Product> query = session.createQuery(hql.toString(), Product.class);

            if (keyword != null && !keyword.trim().isEmpty()) {
                query.setParameter("keyword", "%" + keyword.toLowerCase() + "%");
            }
            if (brandId != null) {
                query.setParameter("brandId", brandId);
            }
            if (categoryId != null) {
                query.setParameter("categoryId", categoryId);
            }
            if (status != null && !status.trim().isEmpty()) {
                query.setParameter("status", status);
            }

            query.setFirstResult((page - 1) * pageSize);
            query.setMaxResults(pageSize);

            return query.list();
        }
    }
}