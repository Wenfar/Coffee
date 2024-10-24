package com.qst.action;

import com.qst.entity.ItemsInfor;
import com.qst.service.ItemsInforService;
import com.qst.service.impl.ItemsInforServiceImpl;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/showItems")
public class ShowItemsServlet extends HttpServlet {
    private ItemsInforService itemsInforService = new ItemsInforServiceImpl();
    protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException, IOException {
        HttpSession session = req.getSession();
        int uid = (Integer)session.getAttribute("id");
        List<ItemsInfor> itemsInfor = null;
        try {
            itemsInfor = itemsInforService.findAllItems(uid);
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
        if (itemsInfor != null) {
            req.setAttribute("itemsInforList", itemsInfor);
            req.getRequestDispatcher("/car.jsp").forward(req,resp);
        }

    }

}
