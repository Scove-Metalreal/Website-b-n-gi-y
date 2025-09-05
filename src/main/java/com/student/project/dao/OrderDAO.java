package com.student.project.dao;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

import com.student.project.config.HibernateUtil;
import com.student.project.model.Order;
import com.student.project.model.OrderDetail;

public class OrderDAO implements IOrderDAO {

    @Override
    public Long insertOrder(Order order) {
        Transaction transaction = null;
        Long orderId = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            
            // Nhờ có CascadeType.ALL, khi lưu Order, các OrderDetail cũng sẽ được tự động lưu theo.
            session.persist(order);
            orderId = order.getId(); // Lấy ID ngay sau khi persist
            
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) {
                transaction.rollback();
            }
            e.printStackTrace();
        }
        return orderId;
    }
    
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
	        String hql = "FROM Order o " +
	                     "LEFT JOIN FETCH o.orderDetails od " +
	                     "LEFT JOIN FETCH od.productDetail pd " +
	                     "LEFT JOIN FETCH pd.product p " +
	                     "WHERE o.id = :orderId";
	        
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
        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();
            session.update(order);
            tx.commit();
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            e.printStackTrace();
        }
    }

    @Override
    public void delete(Long id) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();
            Order order = session.get(Order.class, id);
            if (order != null) {
                session.delete(order);
            }
            tx.commit();
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            e.printStackTrace();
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
}