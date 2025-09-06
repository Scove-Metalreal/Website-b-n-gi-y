package com.student.project.config;

import org.hibernate.SessionFactory;
import org.hibernate.boot.MetadataSources;
import org.hibernate.boot.registry.StandardServiceRegistry;
import org.hibernate.boot.registry.StandardServiceRegistryBuilder;

/**
 * Lớp tiện ích HibernateUtil cung cấp một thể hiện (instance) duy nhất của SessionFactory.
 * SessionFactory là một đối tượng nặng ký (heavyweight object) và thường chỉ được tạo một lần
 * cho mỗi ứng dụng để xử lý các hoạt động cơ sở dữ liệu với Hibernate.
 * Nó giúp quản lý kết nối cơ sở dữ liệu và ánh xạ đối tượng-quan hệ.
 */
public class HibernateUtil {
    // SessionFactory là một biến tĩnh final để đảm bảo chỉ có một thể hiện được tạo và không thay đổi.
    // Nó được khởi tạo khi lớp được tải lần đầu tiên thông qua phương thức buildSessionFactory().
    private static final SessionFactory sessionFactory = buildSessionFactory();

    /**
     * Phương thức tĩnh này chịu trách nhiệm xây dựng SessionFactory.
     * Nó đọc cấu hình từ hibernate.cfg.xml (mặc định) và tạo ra SessionFactory.
     *
     * @return Một thể hiện của SessionFactory đã được cấu hình.
     * @throws ExceptionInInitializerError Nếu có lỗi xảy ra trong quá trình khởi tạo SessionFactory,
     *                                     chẳng hạn như không tìm thấy file cấu hình hoặc lỗi kết nối DB.
     */
    private static SessionFactory buildSessionFactory() {
        // Bước 1: Tạo một StandardServiceRegistry.
        // Registry này chứa các dịch vụ cần thiết cho Hibernate, bao gồm cấu hình kết nối.
        final StandardServiceRegistry registry = new StandardServiceRegistryBuilder()
                .configure() // Tải cấu hình Hibernate từ file hibernate.cfg.xml (mặc định).
                .build();
        try {
            // Bước 2: Tạo MetadataSources từ registry, sau đó xây dựng Metadata và SessionFactory.
            // Metadata chứa thông tin về ánh xạ đối tượng và cấu trúc cơ sở dữ liệu.
            return new MetadataSources(registry).buildMetadata().buildSessionFactory();
        } catch (Throwable ex) {
            // Log lỗi nếu quá trình khởi tạo SessionFactory thất bại.
            System.err.println("Initial SessionFactory creation failed." + ex);
            // Quan trọng: Hủy registry để giải phóng tài nguyên nếu có lỗi.
            StandardServiceRegistryBuilder.destroy(registry);
            // Ném lại ExceptionInInitializerError để báo hiệu lỗi nghiêm trọng trong khởi tạo lớp.
            throw new ExceptionInInitializerError(ex);
        }
    }

    /**
     * Trả về thể hiện SessionFactory đã được tạo.
     * Các thành phần khác của ứng dụng sẽ sử dụng phương thức này để lấy SessionFactory
     * và mở các Session để tương tác với cơ sở dữ liệu.
     *
     * @return Thể hiện SessionFactory duy nhất của ứng dụng.
     */
    public static SessionFactory getSessionFactory() {
        return sessionFactory;
    }

    // Ghi chú: Có thể thêm phương thức đóng SessionFactory khi ứng dụng tắt,
    // ví dụ: public static void shutdown() { getSessionFactory().close(); }
}