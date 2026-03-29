package com.qst.action;
import db.AdminDB;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import java.io.File;
import java.io.IOException;

//管理员界面添加商品到数据库中
@WebServlet("/addItemAdmin")
@MultipartConfig
public class AddItemServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8"); // 设置请求编码
        response.setContentType("text/html; charset=UTF-8"); // 设置响应编码

        String item_name = request.getParameter("item_name");
        String item_price =request.getParameter("item_price");
        String item_describtion = request.getParameter("item_describtion");
        String item_category = request.getParameter("item_category");
        String new_category = request.getParameter("new_category");
        int item_stock = Integer.parseInt(request.getParameter("item_stock"));

        // 检查 itemPrice 是否为 null
        if (item_price == null || item_price.trim().isEmpty()) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "商品价格不能为空");
            return; // 结束方法
        }

        // 使用新的分类名称
        if (new_category != null && !new_category.trim().isEmpty()) {
            item_category = new_category; // 如果提供了新分类名称，则使用新名称
        }

        // 处理文件上传
        Part itemImagePart = request.getPart("item_image");
        String itemImageFileName = itemImagePart.getSubmittedFileName();
        // 设置上传路径
//        String uploadPath = "D:\\IdeaCode\\coffee\\src\\main\\webapp\\picture";
        String uploadPath = "C:\\Users\\Administrator\\Downloads\\Tomcat\\apache-tomcat-9.0.91\\webapps\\coffee\\picture";
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) uploadDir.mkdirs(); // 如果目录不存在，则创建

        // 保存文件
        File file = new File(uploadDir, itemImageFileName);
        itemImagePart.write(file.getAbsolutePath());

        // 将照片名保存至数据库item_image中
        String imagePath = itemImageFileName; // 假设你在 JSP 中用这个路径显示图片
//         插入商品信息到数据库的逻辑
         try {
             AdminDB.addItem(item_name, Float.parseFloat(item_price), item_stock, item_describtion, item_category, imagePath);
             response.sendRedirect("menu_admin.jsp");
         } catch (Exception e) {
             e.printStackTrace();
             response.getWriter().write("数据库menu插入不成功，请重新插入");
         }

    }
}
