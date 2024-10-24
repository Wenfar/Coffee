package com.qst.action;

import com.qst.service.AddToCarService;
import com.qst.service.impl.AddToCarServiceImpl;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/addToCarServlet")
public class AddToCarServlet extends HttpServlet {
    private AddToCarService addTocarService = new AddToCarServiceImpl();

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        String itemIdParam = request.getParameter("item_id");
        String quantityParam = request.getParameter("quantity");

        HttpSession session = request.getSession();
        int uid = (Integer)session.getAttribute("id");
//        Integer order_id = (Integer) session.getAttribute("order_id");
//        if (order_id == null) {
//            // 如果session中没有order_id，则生成一个新的
//            session.setAttribute("order_id", order_id);
//        }
        if (itemIdParam != null && quantityParam != null) {
            int item_id = Integer.parseInt(itemIdParam);
            int quantity = Integer.parseInt(quantityParam);

            boolean isAdd = false;
            if (quantity != 0) {
                try {
                    isAdd = addTocarService.addItemToDB(item_id, quantity,uid);
                } catch (SQLException e) {
                    throw new RuntimeException(e);
                }
            }
            if (isAdd == true) {
                session = request.getSession();
                session.setAttribute("item_added_" + item_id, true);
                response.sendRedirect("market.jsp");
            } else {
                // 将反馈信息作为请求参数发送
                response.sendRedirect("market.jsp?item_id=" + item_id + "&error=exists");            }
        }
    }
}
