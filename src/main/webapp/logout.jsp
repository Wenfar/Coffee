<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="javax.servlet.http.HttpSession" %>
<%
    // 获取当前会话并使其无效（清除会话信息）
    session = request.getSession(false); // 防止创建新会话
    if (session != null) {
        session.invalidate(); // 使会话失效，清除所有信息
    }
    // 重定向到未登录状态的 index.jsp
    response.sendRedirect("index.jsp");
%>
