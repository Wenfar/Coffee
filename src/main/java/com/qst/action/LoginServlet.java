package com.qst.action;


import com.sun.net.httpserver.HttpServer;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;

//管理者登录的Servlet
@WebServlet(name = "LoginServlet",urlPatterns = "/login")
public class LoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String username = req.getParameter("username");
        String password = req.getParameter("password");
        int identify = Integer.parseInt(req.getParameter("identify"));
        Long uid = 0L;

        resp.setContentType("text/html;charset=UTF-8");
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");
        PrintWriter out = resp.getWriter();

        HttpSession session = req.getSession();

//验证登录的方式
        try {
            Database database = new Database();
            Users users = database.login(username, password, identify);// 假设 identify 是之前定义的变量
            if (users == null) {
                // 用户不存在或密码错误，根据 identify 的值跳转到相应的登录页面
                String loginPageUrl;
                switch (identify) {
                    case 1:
                        loginPageUrl = "http://localhost:8080/login_a.jsp"; // 管理者登录页面
                        break;
                    case 2:
                        loginPageUrl = "http://localhost:8080/login_t.jsp"; // 老师登录页面
                        break;
                    case 3:
                        loginPageUrl = "http://localhost:8080/login_s.jsp"; // 学生登录页面
                        break;
                    default:
                        loginPageUrl = "http://localhost:8080/login.jsp"; // 默认跳转到通用登录页面
                }
                out.println("<script type='text/javascript'>alert('该用户不存在或者密码错误'); window.location.href='" + loginPageUrl + "';</script>");
            } else {
                String successPageUrl = "";
                uid = users.getUid();
                session.setAttribute("uid", uid); // userID 是你从登录过程中获取的用户 ID
                session.setAttribute("identify",identify);
                // 登录成功，统一跳转到一个页面，例如 dashboard.jsp
                switch (identify) {
                    case 1:
                        successPageUrl = "http://localhost:8080/users/list"; // 管理者登录页面
                        break;
                    case 2:
                        successPageUrl = "http://localhost:8080/home.jsp"; // 老师登录页面
                        break;
                    case 3:
                        successPageUrl = "http://localhost:8080/home.jsp"; // 学生登录页面
                        break;
                }
                // 登录成功后的统一页面 = "http://localhost:8080/home.jsp"
                out.println("<script type='text/javascript'>alert('欢迎登录 " + ((Users) users).getUsername() + "'); window.location.href='" + successPageUrl + "';</script>");
            }
        } catch (ClassNotFoundException e) {
            out.println("<script type='text/javascript'>alert('类找不到异常：" + e.getMessage() + "');</script>");
        } catch (SQLException e) {
            out.println("<script type='text/javascript'>alert('数据库异常：" + e.getMessage() + "');</script>");
        } catch (NumberFormatException e) {
            out.println("<script type='text/javascript'>alert('参数格式不正确：" + e.getMessage() + "');</script>");
        }

        // req.setAttribute("sharedSession", session);

    }
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
        doPost(req, resp);
    }
}
