package com.qst.action;


import com.qst.entity.ItemsInfor;
import com.qst.entity.Order;
import db.AdminDB;
import db.OrderCreateToDB;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;

@WebServlet("/orders_admin")
public class OrdersAdminServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int uid_search = Integer.parseInt(request.getParameter("uid_search"));
        List<Order> orderList = null;
        try {
            orderList = AdminDB.searchByuid(uid_search);
            request.setAttribute("orderList", orderList);
        }catch (Exception e) {
            e.printStackTrace();
        }

        // 转发请求到 JSP 页面
        request.getRequestDispatcher("/orders_admin.jsp").forward(request, response);
    }

}
