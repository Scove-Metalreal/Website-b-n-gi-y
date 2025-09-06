// File: src/main/java/com/student/project/dao/CartDAO.java
package com.student.project.dao;

import com.student.project.config.HibernateUtil;
import com.student.project.model.Cart;
import com.student.project.model.CartItem;
import org.hibernate.Session;
import org.hibernate.Transaction;
import jakarta.persistence.NoResultException;

public class CartDAO implements ICartDAO {

	@Override
	public Cart findByUserId(Long userId) {
	    try (Session session = HibernateUtil.getSessionFactory().openSession()) {
	        // Câu lệnh HQL mới, JOIN FETCH tất cả các cấp
	        String hql = "FROM Cart c " +
	                     "LEFT JOIN FETCH c.items item " +
	                     "LEFT JOIN FETCH item.productDetail pd " +
	                     "LEFT JOIN FETCH pd.product prod " +
	                     "WHERE c.user.id = :userId";

	        return session.createQuery(hql, Cart.class)
	                      .setParameter("userId", userId)
	                      .uniqueResult();
	    } catch (NoResultException e) {
	        return null; // Không tìm thấy là trường hợp bình thường
	    } catch (Exception e) {
	        e.printStackTrace();
	        return null;
	    }
	}

    @Override
    public Cart createCart(Cart cart) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.persist(cart);
            transaction.commit();
            return cart;
        } catch (Exception e) {
            if (transaction != null && transaction.getStatus().canRollback()) {
                transaction.rollback();
            }
            e.printStackTrace();
            return null;
        }
    }

    @Override
    public void saveOrUpdate(Cart cart) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.merge(cart);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null && transaction.getStatus().canRollback()) {
                transaction.rollback();
            }
            e.printStackTrace();
        }
    }

    @Override
    public CartItem findCartItem(Long cartId, Long productDetailId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery("FROM CartItem ci WHERE ci.cart.id = :cartId AND ci.productDetail.id = :productDetailId", CartItem.class)
                          .setParameter("cartId", cartId)
                          .setParameter("productDetailId", productDetailId)
                          .uniqueResult();
        } catch (NoResultException e) {
            return null;
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
    
    @Override
    public void updateCartItem(CartItem cartItem) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.merge(cartItem);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null && transaction.getStatus().canRollback()) {
                transaction.rollback();
            }
            e.printStackTrace();
        }
    }
    
    @Override
    public CartItem findCartItemById(Long cartItemId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.get(CartItem.class, cartItemId);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    @Override
    public void removeCartItem(Long cartItemId) {
    	Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            CartItem item = session.get(CartItem.class, cartItemId);
            if (item != null) {
                session.remove(item);
            }
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null && transaction.getStatus().canRollback()) {
                transaction.rollback();
            }
            e.printStackTrace();
        }
    }
    
    @Override
    public void clearCart(Long cartId) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.createMutationQuery("DELETE FROM CartItem ci WHERE ci.cart.id = :cartId")
                   .setParameter("cartId", cartId)
                   .executeUpdate();
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null && transaction.getStatus().canRollback()) {
                transaction.rollback();
            }
            e.printStackTrace();
        }
    }
}