<%@ page import="java.sql.Connection" %>
<%@ page import="com.qst.entity.ItemsInfor" %>
<%@ page import="com.qst.entity.Order" %>
<%@ page import="java.util.List" %>
<%@ page import="db.OrderCreateToDB" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>订单管理</title>
</head>
<%--<link href="css/market.css" type="text/css" rel="stylesheet" />--%>
<link href="css/main.css" type="text/css" rel="stylesheet" />
<link href="css/orders_admin.css" type="text/css" rel="stylesheet" />

<body>
<%// 检查是否有登录的用户
    session = request.getSession(false);
    String username = null;
    if (session != null) {
        username = (String) session.getAttribute("username");
    }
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
                <li><a href="add_item.jsp">库存管理</a></li>
            </ul>
        </div>
    </div>

    <div class="right">
        <div class="formcss">
            <form action="orders_admin" method="post">
                请输入用户名：<input type="text" name="uid_search" style="width: 100px; text-align: center;">
                <button type="submit" class="btn" id="btn">确定</button>
            </form>
        </div>

        <div class="tableone">
            <table border="1">
                <thead>
                <tr>
                    <th>订单号</th>
                    <th>支付时间</th>
                    <th>总价</th>
                    <th>详情</th>
                    <th>是否完成支付</th>
                </tr>
                </thead>
                <tbody>
                <%
                    List<Order> orderList = (List<Order>) request.getAttribute("orderList");
                    if (orderList != null && !orderList.isEmpty()) {
                        for (Order order : orderList) {
                            boolean allPaid = true; // 默认假设订单全部已支付
                            for (ItemsInfor item : order.getOrderItems()) {
                                if ("未支付".equals(item.getItem_buy())) { // 检查是否有未支付的商品
                                    allPaid = false; // 如果有未支付的商品，设置为未支付
                                    break; // 找到一个未支付的商品后，提前退出循环
                                }
                            }
                            String paymentStatus = allPaid ? "已支付" : "未支付"; // 根据检查结果设置支付状态

                            // 如果全部商品已支付，显示订单信息
                            if (allPaid) {
                %>
                <tr>
                    <td><%= order.getOrder_id() %></td>
                    <td><%= order.getCreated_time() %></td>
                    <td><%= order.getOrder_total_price() %></td>
                    <td>
                        <table>
                            <thead>
                            <tr>
                                <th>数量</th>
                                <th>商品名</th>
                                <th>单价</th>
                                <th>描述</th>
                            </tr>
                            </thead>
                            <tbody>
                            <% for (ItemsInfor item : order.getOrderItems()) { %>
                            <tr>
                                <td><%= item.getQuantity() %></td>
                                <td><%= item.getItem_name() %></td>
                                <td><%= item.getItem_price() %></td>
                                <td><%= item.getItem_describtion() %></td>
                            </tr>
                            <% } %>
                            </tbody>
                        </table>
                    </td>
                    <td><%= paymentStatus %></td>
                </tr>
                <%
                } else { // 否则只显示详情
                %>
                <tr>
                    <td colspan="3">订单未完成支付</td>
                    <td>
                        <table>
                            <thead>
                            <tr>
                                <th>数量</th>
                                <th>商品名</th>
                                <th>单价</th>
                                <th>描述</th>
                            </tr>
                            </thead>
                            <tbody>
                            <% for (ItemsInfor item : order.getOrderItems()) { %>
                            <tr>
                                <td><%= item.getQuantity() %></td>
                                <td><%= item.getItem_name() %></td>
                                <td><%= item.getItem_price() %></td>
                                <td><%= item.getItem_describtion() %></td>
                            </tr>
                            <% } %>
                            </tbody>
                        </table>
                    </td>
                    <td><%= paymentStatus %></td>
                </tr>
                <%
                        }
                    }
                } else {
                %>
                <tr><td colspan="5">无订单数据。</td></tr>
                <%
                    }
                %>
                </tbody>
            </table>
        </div>
    </div>


</div>



</body>
</html>
