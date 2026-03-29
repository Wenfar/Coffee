package com.qst.action;

import com.qst.entity.ItemsInfor;
import com.qst.entity.Order;
import db.OrderCreateToDB;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/OrderCreateServlet")
public class OrderCreateServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        int uid = Integer.parseInt(request.getParameter("uid"));
        String[] item_ids = request.getParameterValues("item_id");
        String[] new_quantities = request.getParameterValues("new_quantity");
        String[] new_total_prices = request.getParameterValues("new_total_price");
        List<ItemsInfor> items = new ArrayList<>();
        float order_total_price = 0;
        if (item_ids != null && new_quantities != null && new_total_prices != null && item_ids.length == new_quantities.length && item_ids.length == new_total_prices.length) {
            for (int i = 0; i < item_ids.length; i++) {
                int itemId = Integer.parseInt(item_ids[i]);
                int new_quantity = Integer.parseInt(new_quantities[i]);
                float new_total_price = Float.parseFloat(new_total_prices[i]);

                // 创建 ItemsInfor 对象并添加到列表
                ItemsInfor item = new ItemsInfor();
                item.setItem_id(itemId);
                item.setQuantity(new_quantity);
                // 假设你可以从数据库获取每个商品的单价
                item.setTotal_price(new_total_price);
                item.setUid(uid);// 需要实现的获取价格的方法
                items.add(item);
                order_total_price += new_total_price; // 累加到订单总价
            }
        }else {
            response.setContentType("text/html;charset=UTF-8");
            try (PrintWriter out = response.getWriter()) {
                out.println("<script type='text/javascript'>alert('订单创建失败，请检查输入'); " +
                        "window.location.href='cart.jsp';</script>");
            }
            return;
        }
        LocalDateTime created_time = LocalDateTime.now();
        Order order = new Order(uid, order_total_price, created_time, "制作中", items);
        OrderCreateToDB orderCreateToDB = new OrderCreateToDB();

        try {
            orderCreateToDB.saveOrders(order);
            // 如果订单保存成功，重定向到成功页面
            response.sendRedirect("car.jsp");
        } catch (Exception e) {
            // 如果订单保存失败，将错误信息设置为请求属性
            response.setContentType("text/html;charset=UTF-8");
            try (PrintWriter out = response.getWriter()) {
                // 显示库存不足的消息
                out.println("<script type='text/javascript'>alert('" + e.getMessage() + "'); " +
                        "window.location.href='/coffee/showItems';</script>");
            }
        }
    }
}