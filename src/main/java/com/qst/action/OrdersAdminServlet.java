package com.qst.action;
import com.qst.entity.Order;
import db.AdminDB;
import db.OrderCreateToDB;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/orders_admin")
public class OrdersAdminServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String order_id_search_str = request.getParameter("order_id_search");
        List<Order> orderList = null;
        if (order_id_search_str != null && ! order_id_search_str.isEmpty()) {
            int order_id_search = Integer.parseInt(order_id_search_str);
            // 根据订单号查询
            try {
                orderList = AdminDB.findOrderById(order_id_search);
            } catch (SQLException e) {
                throw new RuntimeException(e);
            }
        } else {
            // 查询所有订单
            try {
                orderList = AdminDB.findAllOrders();
            } catch (SQLException e) {
                throw new RuntimeException(e);
            }
        }

        // 将订单列表设置到请求属性中
        request.setAttribute("orderList", orderList);
        // 转发请求到 JSP 页面
        request.getRequestDispatcher("/orders_admin.jsp").forward(request, response);
    }

}
