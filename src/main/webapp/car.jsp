<%@ page import="com.qst.entity.ItemsInfor" %>
<%@ page import="java.util.List" %>
<%@ page import="javax.swing.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>购物车</title>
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
%>
<%
    String errorMessage = (String) request.getAttribute("errorMessage");
    if (errorMessage != null && !errorMessage.isEmpty()) {
%>
<h2>发生错误：</h2>
<p><%= errorMessage %></p>
<%
    }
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

<div class="tableone">
    <form action="OrderCreateServlet" method="post">
        <table border="1">
            <thead>
            <tr><th>名称</th><th>详情</th><th>库存</th><th>总价</th><th>数量</th>
                <%--            <th>状态</th>--%>
            </thead>
            <tbody>
    <%
        List<ItemsInfor> itemsInforList = (List<ItemsInfor>) request.getAttribute("itemsInforList");
        if (itemsInforList == null || itemsInforList.isEmpty()) {
    %>
    <tr>
        <td colspan="5" style="text-align: center;">    <p>购物车为空，请前往<a href="market.jsp">商店</a>购买</p> </td>
    </tr>
    <%
    } else {
    %>

        <%
            for (ItemsInfor i : itemsInforList) {
        %>
        <tr><td><%= i.getItem_name() %></td>
            <td><%= i.getItem_describtion() %></td>
            <td><%= i.getItem_stock() %></td>
            <td>
                <span class="totalPrice" data-price="<%= i.getItem_price() %>"><%= i.getItem_price() * i.getQuantity() %></span>
            </td>

            <input type="hidden" name="new_total_price" class="totalPriceInput" value="<%= i.getItem_price() * i.getQuantity() %>">
            <input type="hidden" name="uid" value="<%= (Integer)session.getAttribute("id") %>">
            <td>
                <button type="button" class="decrease">-</button>
                <input type="text" name="new_quantity" class="quantity" value="<%= i.getQuantity() %>" style="width: 50px; text-align: center;" readonly>
                <button type="button" class="increase">+</button>
                <input type="hidden" name="item_id" value="<%= i.getItem_id() %>">
            </td>

        </tr>
        <%
            }
        %>
        </tbody>
        <!-- 表格底部（tfoot） -->
        <tfoot>
        <tr>
            <td colspan="5" style="text-align: center;">
                <button type="submit" class="pay_btn" id="createOrder">创建订单</button>
<%--                <button type="submit" class="pay_btn">取消订单</button>--%>
            </td>
        </tr>
        </tfoot>
        <%
            }
        %>
        <tr>
            <td colspan="5" style="text-align: center"><button type="button" class="history_btn">历史订单</button> </td>
        </tr>



    </table>
    </form>


</div>

<script>
    // 获取所有的 increase 和 decrease 按钮以及 quantity 输入框
    const increaseButtons = document.querySelectorAll('.increase');
    const decreaseButtons = document.querySelectorAll('.decrease');
    const quantityInputs = document.querySelectorAll('.quantity');

    // 获取所有的 increase, decrease 按钮、数量输入框和总价元素
    const totalPriceElements = document.querySelectorAll('.totalPrice');
    const totalPriceInputs = document.querySelectorAll('input[name="new_total_price"]');

    // 更新每个商品的总价
    function updateTotalPrice(index) {
        let quantity = parseInt(quantityInputs[index].value);
        let itemPrice = parseFloat(totalPriceElements[index].getAttribute('data-price')); // 获取单价
        let newTotalPrice = quantity * itemPrice;
        totalPriceElements[index].innerText = newTotalPrice.toFixed(2);  // 更新总价显示
        totalPriceInputs[index].value = newTotalPrice.toFixed(2);  // 更新隐藏的总价输入框
    }

    increaseButtons.forEach((button, index) => {
        button.addEventListener('click', function() {
            let currentQuantity = parseInt(quantityInputs[index].value);
            currentQuantity += 1;
            quantityInputs[index].value = currentQuantity;
            updateTotalPrice(index);  // 更新总价
        });
    });

    // 为每个减少按钮添加点击事件
    decreaseButtons.forEach((button, index) => {
        button.addEventListener('click', function() {
            let currentQuantity = parseInt(quantityInputs[index].value);
            currentQuantity -= 1;
            if (currentQuantity < 0) {
                currentQuantity = 0;
            }
            quantityInputs[index].value = currentQuantity;
            updateTotalPrice(index);  // 更新总价
        });
    });

    document.addEventListener('DOMContentLoaded', function() {
        // 获取按钮元素
        var historyButton = document.querySelector('.history_btn');
        // 为按钮添加点击事件监听器
        historyButton.addEventListener('click', function() {
            // 改变浏览器的当前位置到history.jsp
            window.location.href = 'history.jsp';
        });
    });
</script>

</body>
</html>