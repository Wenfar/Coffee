package com.qst.action;

import db.AdminDB;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/updateOrderStatus")
public class OrderStatusAdminServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException, IOException {
        request.setCharacterEncoding("UTF-8"); // 设置请求编码
        response.setContentType("text/html; charset=UTF-8"); // 设置响应编码

        String orderId = request.getParameter("order_id");
        String newStatus = request.getParameter("new_status");

        // 更新数据库中的订单状态
        AdminDB.updateOrderStatus(orderId, newStatus);
        // 更新数据库逻辑...
//        response.sendRedirect("order_admin.jsp");
        // 更新数据库逻辑...
        RequestDispatcher dispatcher = request.getRequestDispatcher("orders_admin.jsp");
        dispatcher.forward(request, response);

    }
}
