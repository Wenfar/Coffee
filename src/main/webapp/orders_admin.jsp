<%@ page import="java.sql.Connection" %>
<%@ page import="com.qst.entity.ItemsInfor" %>
<%@ page import="com.qst.entity.Order" %>
<%@ page import="java.util.List" %>
<%@ page import="db.OrderCreateToDB" %>
<%@ page import="com.qst.util.JDBCUtil" %>
<%@ page import="java.sql.ResultSet" %>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="java.sql.SQLException" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>订单管理</title>
</head>
<link href="css/main.css" type="text/css" rel="stylesheet" />
<link href="css/orders_admin.css" type="text/css" rel="stylesheet" />
<body>
<%// 检查是否有登录的用户
    session = request.getSession(false);
    String username = null;
    if (session != null) {
        username = (String) session.getAttribute("username");
    }

    String orderId = request.getParameter("order_id");
    String newStatus = request.getParameter("new_status");

    if (orderId != null && newStatus != null) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;

        try {
            conn = JDBCUtil.getConnection();
            String sql = "UPDATE orders SET order_status = ? WHERE order_id = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, newStatus);
            pstmt.setString(2, orderId);
            rs = pstmt.executeQuery();
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            JDBCUtil.close(conn, pstmt,rs);
        }
    }
%>

<div class="menu-bar">
    <h1 class="logo">winning coffee</h1>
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

    <div class="right">
        <div class="formcss">
            <form action="orders_admin" method="post">
                请输入订单号：<input type="text" name="order_id_search" style="width: 100px; text-align: center;">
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
                    <th>制作情况</th>
                </tr>
                </thead>
                <tbody>
                <%
                    List<Order> orderList = (List<Order>) request.getAttribute("orderList");
                    if (orderList != null && !orderList.isEmpty()) {
                        for (Order order : orderList) {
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

                    <td>
                        <%= order.getOrder_status() %><br>
                        <button onclick="updateOrderStatus('<%= order.getOrder_id() %>', '<%= order.getOrder_status().equals("制作中") ? "已完成" : "制作中" %>')">
                            点击设为<%= order.getOrder_status().equals("制作中") ? "已完成" : "制作中" %>
                        </button>
                    </td>


                </tr>
                <%
                        }
                    }else {
                %>
                <tr><td colspan="5" >无订单数据</td> </tr>
                <% } %>
                </tbody>
            </table>
        </div>
    </div>
</div>

<script>
    function updateOrderStatus(orderId, newStatus) {
        const xhr = new XMLHttpRequest();
        xhr.open("POST", "updateOrderStatus", true); // 设定请求的目标 Servlet
        xhr.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");
        xhr.onreadystatechange = function () {
            if (xhr.readyState === 4 && xhr.status === 200) {
                alert('订单状态更新成功！');
                location.reload(); // 刷新页面以显示最新数据
            }
        };
        xhr.send("order_id=" + orderId + "&new_status=" + newStatus);
    }
</script>



</body>
</html>
