package com.qst.action;

import db.Database;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.net.URLDecoder;
import java.sql.SQLException;

@WebServlet(name = "RegisterServlet",urlPatterns = "/register")
public class RegisterServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        response.setContentType("text/html;charset=UTF-8");
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");
        String identify = request.getParameter("identify");
        System.out.println("identify: " + identify);
        PrintWriter out = response.getWriter();

        Database database = null; // 创建Database对象
        try {
            database = new Database();
        } catch (ClassNotFoundException e) {
            throw new RuntimeException(e);
        }

        try {
            String redirectUrl = getRedirectUrl(identify);
            // 检查用户名是否已存在
            if (database.checkUsernameExists(username)) {
                out.println("<script type='text/javascript'>alert('注册失败：用户名已存在，请选择其他用户名'); " +
                        "window.location.href='" + redirectUrl + "';</script>");
                return;
            }

            // 密码和确认密码比较
            if (!password.equals(confirmPassword)) {
                out.println("<script type='text/javascript'>alert('注册失败：密码和确认密码不匹配，请重新输入'); " +
                        "window.location.href='" + redirectUrl + "';</script>");
                return;
            }else {
                // 执行插入操作
                database.insert(username, password, identify);
                System.out.println("Identify: " + identify);  // 打印 identify 值进行调试
                // 根据用户身份跳转到相应的登录页面
                out.println("<script type='text/javascript'>alert('注册成功，请登录'); " +
                        "window.location.href='" + redirectUrl + "';</script>");
            }


        } catch (IllegalArgumentException e) {
            String redirectUrl = getRedirectUrl(identify);
            out.println("<script type='text/javascript'>alert('" + e.getMessage() + "'); " +
                    "window.location.href='" + redirectUrl + "';</script>");
        } catch (SQLException e) {
            out.println("<script type='text/javascript'>alert('注册失败：数据库错误，请稍后再试');</script>");
        } finally {
            if (database != null) {
                try {
                    database.close(); // 关闭数据库连接
                } catch (SQLException e) {
                    // 可以记录日志或忽略
                }
            }
        }
    }

    // 辅助方法，根据用户身份获取重定向URL
    private String getRedirectUrl(String identify) {
        switch (identify) {
            case "admin_identify":
                return "http://localhost:8080/coffee/login_admin.jsp"; // 管理者登录页面
            case "user_identify":
                return "http://localhost:8080/coffee/login_user.jsp"; // 学生登录页面
            default:
                return "http://localhost:8080/coffee/login.jsp"; // 默认登录页面
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        doPost(request, response);
    }
}
