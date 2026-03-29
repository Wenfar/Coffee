<%@ page import="db.OrderCreateToDB" %>
<%@ page import="java.sql.SQLException" %>
<%@ page import="com.qst.entity.Order" %>
<%@ page import="java.util.List" %>
<%@ page import="com.qst.entity.ItemsInfor" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>历史订单</title>
</head>
<link href="css/main.css" type="text/css" rel="stylesheet" />
<link href="css/car.css"  type="text/css" rel="stylesheet" />
<body>
<%// 检查是否有登录的用户
    session = request.getSession(false);
    String username = null;
    if (session != null) {
        username = (String) session.getAttribute("username");
    }

    //根据uid在orders表中搜索订单号
    int uid = (int) session.getAttribute("id");
    List<Order> orderList = null;
    orderList = OrderCreateToDB.searchOrders(uid);
    request.setAttribute("orderList", orderList);
%>

<div class="menu-bar">
    <h1 class="logo">winning coffee</h1>
    <ul>
        <li><a href="index.jsp">首页</a></li>
        <!-- 根据是否登录决定跳转 ,把 market.jsp 链接改成 #，防止在点击时默认跳转。-->
        <li><a href="#" id="marketLink">商品</a><i class="fas fa-caret-down"></i></li>
        <li><a href="#" id="cartLink">购物车</a></li>
        </li>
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
    document.getElementById('marketLink').addEventListener('click', function(e) {
        <% if (username != null) { %>
        // 如果用户已登录，跳转到 market.jsp
        window.location.href = 'market.jsp';
        <% } else { %>
        // 如果未登录，弹出提示并跳转到 login.jsp
        alert('请先登录！');
        window.location.href = 'login.jsp';
        <% } %>
    });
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
<h2>历史订单</h2>
<div class="tableone">
    <table border="1">
        <thead>
        <tr>
            <th>订单号</th>
            <th>支付时间</th>
            <th>总价</th>
            <th>详情</th>
            <th>完成情况</th>
        </tr>
        </thead>
        <tbody>
        <%  for (Order order : (List<Order>) request.getAttribute("orderList")) { %>
        <tr>
            <td><%= order.getOrder_id() %></td>
            <td><%= order.getCreated_time() %></td>
            <td><%= order.getOrder_total_price() %></td>
            <td>
                <table>
                    <thead><tr><th>数量</th>
                        <th>商品名</th>
                        <th>单价</th>
                        <th>描述</th>
                    </tr></thead>
                    <tbody>
                    <%for (ItemsInfor item : order.getOrderItems()) {%>
                    <tr>
                        <td><%= item.getQuantity() %></td>
                        <td><%= item.getItem_name() %></td>
                        <td><%= item.getItem_price() %></td>
                        <td><%= item.getItem_describtion() %></td>
                    </tr>
                    <%}%>
                    </tbody>
                </table>
            </td>
            <td>
                <% if (order.getOrder_status().equals("制作中")) { %>
                制作中，请稍后
                <% } else { %>
                <%= order.getOrder_status() %>，取餐号为<%= order.getOrder_id()%>
                <% } %>
            </td>
        </tr>
        <% } %>
        </tbody>
    </table>
</div>
</body>
</html>
