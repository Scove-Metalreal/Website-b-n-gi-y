package com.student.project.dao;

import java.util.Collections;
import java.util.List;

import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;
import org.hibernate.resource.transaction.spi.TransactionStatus; // Import này

import com.student.project.config.HibernateUtil;
import com.student.project.model.Order;

public class OrderDAO implements IOrderDAO {

    // Hợp nhất insertOrder và create thành một phương thức tạo chính
    @Override
    public Order create(Order order) { // Đổi kiểu trả về thành Order
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            
            // Persist Order. Nhờ CascadeType.ALL, các OrderDetail cũng sẽ được lưu.
            session.persist(order);
            
            transaction.commit();
            return order; // Trả về đối tượng Order đã được persist
        } catch (Exception e) {
            if (transaction != null && transaction.getStatus() == TransactionStatus.ACTIVE || transaction.getStatus() == TransactionStatus.MARKED_ROLLBACK) {
                 transaction.rollback(); // Chỉ rollback nếu transaction còn active hoặc đã bị đánh dấu lỗi
            }
            e.printStackTrace();
            // Ném lại ngoại lệ để Service có thể xử lý, hoặc trả về null như hiện tại
            // Tốt hơn là ném lại, để tầng Service có thể thông báo lỗi chi tiết hơn.
            throw new RuntimeException("Error creating order: " + e.getMessage(), e); // Ném lại RuntimeException
        }
    }
    
    // Các phương thức khác giữ nguyên
    @Override
    public List<Order> findAll(int pageNumber, int pageSize) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            String hql = "FROM Order ORDER BY createdAt DESC";
            return session.createQuery(hql, Order.class)
                          .setFirstResult((pageNumber - 1) * pageSize)
                          .setMaxResults(pageSize)
                          .getResultList();
        }
    }

    @Override
    public long countAll() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            String hql = "SELECT COUNT(o.id) FROM Order o";
            return session.createQuery(hql, Long.class).uniqueResult();
        }
    }
    
    @Override
    public Order findById(long id) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            // Sử dụng nhiều JOIN FETCH để tải tất cả các đối tượng liên quan
            // Đảm bảo tên thuộc tính khớp: orderDetails
            String hql = "SELECT o FROM Order o " +
                         "LEFT JOIN FETCH o.orderDetails od " + // orderDetails từ Order.java
                         "LEFT JOIN FETCH od.productDetail pd " +
                         "LEFT JOIN FETCH pd.product p " +
                         "WHERE o.id = :orderId";
            
            // Sử dụng uniqueResult() an toàn hơn getSingleResult() khi có thể không có kết quả
            return session.createQuery(hql, Order.class)
                          .setParameter("orderId", id)
                          .uniqueResult(); 
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    @Override
    public void update(Order order) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.merge(order);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null && transaction.getStatus().canRollback()) { // canRollback() là tốt
                transaction.rollback();
            }
            e.printStackTrace();
            throw new RuntimeException("Error updating order: " + e.getMessage(), e); // Ném lại
        }
    }

    @Override
    public void delete(Long id) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();
            Order order = session.get(Order.class, id);
            if (order != null) {
                session.remove(order); // Sử dụng remove thay vì delete cho JPA/Hibernate 6
            }
            tx.commit();
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            e.printStackTrace();
            throw new RuntimeException("Error deleting order: " + e.getMessage(), e); // Ném lại
        }
    }
    
    @Override
    public List<Order> search(String keyword, String paymentMethod, String paymentStatus, String deliveryStatus, int pageNumber, int pageSize) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            StringBuilder hql = new StringBuilder("FROM Order o WHERE 1=1");
            
            // Thêm các điều kiện tìm kiếm nếu có
            if (keyword != null && !keyword.isEmpty()) {
                hql.append(" AND LOWER(o.consigneeName) LIKE :keyword");
            }
            if (paymentMethod != null && !paymentMethod.isEmpty()) {
                hql.append(" AND o.paymentMethod = :paymentMethod");
            }
            if (paymentStatus != null && !paymentStatus.isEmpty()) {
                hql.append(" AND o.paymentStatus = :paymentStatus");
            }
            if (deliveryStatus != null && !deliveryStatus.isEmpty()) {
                hql.append(" AND o.deliveryStatus = :deliveryStatus");
            }
            hql.append(" ORDER BY o.createdAt DESC");

            Query<Order> query = session.createQuery(hql.toString(), Order.class);

            // Gán giá trị cho các tham số
            if (keyword != null && !keyword.isEmpty()) {
                query.setParameter("keyword", "%" + keyword.toLowerCase() + "%");
            }
            if (paymentMethod != null && !paymentMethod.isEmpty()) {
                query.setParameter("paymentMethod", Order.PaymentMethod.valueOf(paymentMethod));
            }
            if (paymentStatus != null && !paymentStatus.isEmpty()) {
                query.setParameter("paymentStatus", paymentStatus);
            }
            if (deliveryStatus != null && !deliveryStatus.isEmpty()) {
                query.setParameter("deliveryStatus", deliveryStatus);
            }

            return query.setFirstResult((pageNumber - 1) * pageSize)
                        .setMaxResults(pageSize)
                        .getResultList();
        }
    }

    @Override
    public long countBySearch(String keyword, String paymentMethod, String paymentStatus, String deliveryStatus) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            StringBuilder hql = new StringBuilder("SELECT COUNT(o.id) FROM Order o WHERE 1=1");
            
            // Thêm các điều kiện tìm kiếm nếu có
            if (keyword != null && !keyword.isEmpty()) {
                hql.append(" AND LOWER(o.consigneeName) LIKE :keyword");
            }
            if (paymentMethod != null && !paymentMethod.isEmpty()) {
                hql.append(" AND o.paymentMethod = :paymentMethod");
            }
            if (paymentStatus != null && !paymentStatus.isEmpty()) {
                hql.append(" AND o.paymentStatus = :paymentStatus");
            }
            if (deliveryStatus != null && !deliveryStatus.isEmpty()) {
                hql.append(" AND o.deliveryStatus = :deliveryStatus");
            }

            Query<Long> query = session.createQuery(hql.toString(), Long.class);

            // Gán giá trị cho các tham số
            if (keyword != null && !keyword.isEmpty()) {
                query.setParameter("keyword", "%" + keyword.toLowerCase() + "%");
            }
            if (paymentMethod != null && !paymentMethod.isEmpty()) {
                query.setParameter("paymentMethod", Order.PaymentMethod.valueOf(paymentMethod));
            }
            if (paymentStatus != null && !paymentStatus.isEmpty()) {
                query.setParameter("paymentStatus", paymentStatus);
            }
            if (deliveryStatus != null && !deliveryStatus.isEmpty()) {
                query.setParameter("deliveryStatus", deliveryStatus);
            }

            return query.getSingleResult();
        }
    }
    
    @Override
    public List<Order> findByUserId(Long userId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery("FROM Order o WHERE o.user.id = :userId ORDER BY o.createdAt DESC", Order.class)
                          .setParameter("userId", userId)
                          .list();
        } catch (Exception e) {
            e.printStackTrace();
            return Collections.emptyList();
        }
    }
}