
package com.student.project.controller;

import java.io.IOException;
import com.student.project.model.User;
import com.student.project.service.CartService;
import com.student.project.service.ICartService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

/**
 * Servlet này xử lý các yêu cầu thêm sản phẩm vào giỏ hàng.
 * Nó nhận dữ liệu sản phẩm (ID, số lượng, size, màu sắc) từ form,
 * thực hiện logic thêm vào giỏ hàng thông qua CartService,
 * và sau đó chuyển hướng người dùng đến trang phù hợp.
 */
@WebServlet(urlPatterns = "/add-to-cart")
public class AddToCartServlet extends HttpServlet {
    /**
     * ID phiên bản nối tiếp, được sử dụng để duy trì tính tương thích trong quá trình
     * tuần tự hóa (serialization) các đối tượng Servlet.
     */
    private static final long serialVersionUID = 1L;
    
    /**
     * Đối tượng dịch vụ quản lý các hoạt động liên quan đến giỏ hàng.
     * Được khởi tạo là một thể hiện của CartService.
     */
    private ICartService cartService = new CartService();

    /**
     * Xử lý các yêu cầu POST đến URL "/add-to-cart".
     * Phương thức này nhận dữ liệu sản phẩm từ form, thêm sản phẩm vào giỏ hàng của người dùng,
     * và chuyển hướng người dùng dựa trên hành động (thêm vào giỏ hoặc mua ngay) và kết quả.
     *
     * @param req Đối tượng HttpServletRequest chứa yêu cầu từ client.
     * @param resp Đối tượng HttpServletResponse chứa phản hồi sẽ gửi về client.
     * @throws ServletException Nếu có lỗi servlet xảy ra trong quá trình xử lý.
     * @throws IOException Nếu có lỗi I/O xảy ra trong quá trình xử lý yêu cầu/phản hồi.
     */
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        // Lấy session hiện tại.
        HttpSession session = req.getSession();
        // Lấy đối tượng User từ session. Giả định người dùng đã đăng nhập.
        User user = (User) session.getAttribute("account");
        // Lấy tham số 'action' từ request để xác định hành động mong muốn ("addToCart" hoặc "buyNow").
        String action = req.getParameter("action"); 
        // Lấy tham số 'productId' dưới dạng chuỗi.
        String productIdStr = req.getParameter("productId");

        try {
            // Chuyển đổi productId từ chuỗi sang kiểu long.
            long productId = Long.parseLong(productIdStr);
            // Chuyển đổi số lượng từ chuỗi sang kiểu int.
            int quantity = Integer.parseInt(req.getParameter("quantity"));
            // Chuyển đổi size từ chuỗi sang kiểu int.
            int size = Integer.parseInt(req.getParameter("size"));
            // Lấy màu sắc sản phẩm từ request.
            String color = req.getParameter("color");

            // Gọi dịch vụ để thêm sản phẩm vào giỏ hàng.
            // Phương thức này sẽ trả về true nếu thêm thành công, false nếu không.
            boolean success = cartService.addToCart(user.getId(), productId, size, color, quantity);
            
            // Xử lý chuyển hướng dựa trên hành động và kết quả.
            if ("buyNow".equals(action)) {
                // Nếu hành động là "Mua ngay", chuyển hướng trực tiếp đến trang giỏ hàng.
                // Việc thêm vào giỏ hàng đã được xử lý bởi cartService.
                resp.sendRedirect(req.getContextPath() + "/cart");
            } else { // Nếu là hành động "Thêm vào giỏ"
                if (success) {
                    // Nếu thêm vào giỏ thành công, chuyển hướng về trang chi tiết sản phẩm
                    // với tham số 'addSuccess=true' để hiển thị thông báo thành công.
                    resp.sendRedirect(req.getContextPath() + "/product-detail?id=" + productId + "&addSuccess=true");
                } else {
                    // Nếu thêm vào giỏ thất bại, chuyển hướng về trang chi tiết sản phẩm
                    // với tham số 'error=failed_to_add' để hiển thị thông báo lỗi.
                    resp.sendRedirect(req.getContextPath() + "/product-detail?id=" + productId + "&error=failed_to_add");
                }
            }
        } catch (NumberFormatException e) {
            // Xử lý lỗi nếu các tham số số (productId, quantity, size) không hợp lệ.
            e.printStackTrace(); // In lỗi ra console để debug.
            // Chuyển hướng về trang chi tiết sản phẩm với thông báo lỗi tham số không hợp lệ.
            resp.sendRedirect(req.getContextPath() + "/product-detail?id=" + productIdStr + "&error=invalid_parameters");
        } catch (Exception e) {
            // Xử lý các loại lỗi khác có thể xảy ra trong quá trình thêm vào giỏ.
            e.printStackTrace(); // In lỗi ra console để debug.
            // Chuyển hướng về trang chi tiết sản phẩm với thông báo lỗi hệ thống.
            resp.sendRedirect(req.getContextPath() + "/product-detail?id=" + productIdStr + "&error=system_error");
        }
    }
}