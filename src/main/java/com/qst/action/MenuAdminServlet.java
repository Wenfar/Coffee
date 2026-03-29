package com.qst.action;

import db.AdminDB;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/menuAdmin")
public class MenuAdminServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8"); // 设置请求编码
        response.setContentType("text/html; charset=UTF-8"); // 设置响应编码

        String action = request.getParameter("action");
        String item_id = request.getParameter("item_id");
        String item_name = request.getParameter("item_name");
        String item_price = request.getParameter("item_price");
        String item_stock = request.getParameter("item_stock");
        String item_describtion = request.getParameter("item_describtion");

        try {
            if ("modify_btn".equals(action)) {
                // 调用修改方法
                AdminDB.modify_menu(item_id, item_name, item_price, item_stock, item_describtion);
                response.sendRedirect("menu_admin.jsp"); // 重定向到成功页面
            } else if ("delete_btn".equals(action)) {
                // 调用删除方法
                AdminDB.delete_menu(item_id);
                response.sendRedirect("menu_admin.jsp"); // 重定向到成功页面
            }
        }catch (Exception e) {
            e.printStackTrace();

        }
    }



}
