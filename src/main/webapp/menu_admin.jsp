<%@ page import="java.sql.Connection" %>
<%@ page import="com.qst.util.JDBCUtil" %>
<%@ page import="java.sql.ResultSet" %>
<%@ page import="java.sql.PreparedStatement" %>
<%--<%@ page contentType="text/html;charset=UTF-8" language="java" %>--%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<html>
<head>
    <title>添加商品</title>
</head>
<body>
<link href="css/market.css" type="text/css" rel="stylesheet" />
<%// 检查是否有登录的用户
    session = request.getSession(false);
    String username = null;
    if (session != null) {
        username = (String) session.getAttribute("username");
    }
    String i_category = request.getParameter("item_category");
    if (i_category == null){
        i_category = "人气TOP";
    }
    Connection conn = JDBCUtil.getConnection();
    String sql1 = "select * from menu";
    ResultSet rs1;
    PreparedStatement stm1;
    stm1 = conn.prepareStatement(sql1);
    rs1 = stm1.executeQuery();
    String error = request.getParameter("error");
    String itemIdWithError = request.getParameter("item_id");
%>



<div class="menu-bar">
    <h1 class="logo">lucking coffee</h1>
    <ul>
        <% if (username == null) { %><!-- 未登录时显示登录/注册按钮 -->
        <li>
            <button id="loginRegisterButton" type="button">登录/注册</button>
            <script>
                document.getElementById('loginRegisterButton').addEventListener('click', function() {
                    window.location.href = 'login.jsp';
                });
            </script>
        </li>
        <% } else { %>
        <li><!-- 已登录时显示用户名和退出按钮 -->
            <button type="button"><%= username %></button>
        </li>
        <li>
            <button id="logoutButton" type="button">退出登录</button>
            <script>
                document.getElementById('logoutButton').addEventListener('click', function() {
                    window.location.href = 'logout.jsp';
                });
            </script>
        </li>
        <% } %>
    </ul>
</div>
<script>
    document.getElementById('cartLink').addEventListener('click', function(e) {
        <% if (username != null) { %>
        // 如果用户已登录，跳转到 first.jsp (购物车页面)
        window.location.href = '/coffee/showItems';
        <% } else { %>
        // 如果未登录，弹出提示并跳转到 login.jsp
        alert('请先登录！');
        window.location.href = 'login.jsp';
        <% } %>
    });
</script>



<div class="container">
    <div class="qqq">
        <!--左边！！-->
        <div class="sidebar">
            <ul>
                <li><a href="orders_admin.jsp">订单管理</a></li>
                <li><a href="menu_admin.jsp">商品管理</a></li>
                <li><a href="add_item.jsp">添加商品</a></li>
            </ul>
        </div>
    </div>


    <div class="subjectq">
            <%
                while (rs1.next()) {
//                    String item_id = String.valueOf(rs1.getInt("item_id"));
            %>
        <div class="subjectoneq">
        <form action="menuAdmin" method="post">
                <img src="picture/<%=rs1.getString("item_image")%>" style="width: 300px; height: auto;">
                <div class="subjecttextone">
                    商品名称：<input name="item_name" value="<%=rs1.getString("item_name")%>"/>
                </div>
                <div class="subjecttextone">
                    商品分类：<input name="item_category" value="<%=rs1.getString("item_category")%>"/>
                </div>
                <div class="subjecttexttwo">
                    单价：￥<input name="item_price" value="<%=rs1.getString("item_price")%>"/>
                </div>
            <div class="subjecttextfive">
                库存：<input name="item_stock" value="<%=rs1.getString("item_stock")%>"/>
            </div>
            <div class="subjecttextfive">
                描述：<input name="item_describtion" value="<%=rs1.getString("item_describtion")%>"/>
            </div>
            <div>
                <button type="submit" value="modify_btn" name="action">确定修改</button>
                <button type="submit" value="delete_btn" name="action">删除</button>
            </div>
            <input type="hidden" name="item_id" value="<%=rs1.getString("item_id")%>">
        </form>
        </div>
            <%}%>


    </div>

</div>

<script>

</script>
</body>
</html>
