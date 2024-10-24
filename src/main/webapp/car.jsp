<%@ page import="com.qst.entity.ItemsInfor" %>
<%@ page import="java.util.List" %>
<%@ page import="javax.swing.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>购物车</title>
</head>
<body>
<%--<link href="css/market.css" type="text/css" rel="stylesheet" />--%>
<link href="css/main.css" type="text/css" rel="stylesheet" />
<link href="css/car.css"  type="text/css" rel="stylesheet">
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
    <%
        List<ItemsInfor> itemsInforList = (List<ItemsInfor>) request.getAttribute("itemsInforList");
        if (itemsInforList == null || itemsInforList.isEmpty()) {
    %>
    <p>No items available.</p>
    <%
    } else {
    %>
    <table border="1">
        <thead>
        <tr><th>名称</th><th>详情</th><th>总价</th><th>数量</th></tr>
        </thead>
        <tbody>
        <%
            for (ItemsInfor i : itemsInforList) {
        %>
        <tr><td><%= i.getItem_name() %></td>
            <td><%= i.getItem_describtion() %></td>
            <td><%= i.getTotal_price() %></td>
            <td>
                <button type="button" class="decrease">-</button>
                <input type="text" name="quantity" class="quantity" value="0">
                <button type="button" class="increase">+</button>
            </td>
        </tr>
        <%
            }
        %>
        </tbody>
    </table>
    <%
        }
    %>
</div>

<script>
    // 获取所有的 increase 和 decrease 按钮以及 quantity 输入框
    const increaseButtons = document.querySelectorAll('.increase');
    const decreaseButtons = document.querySelectorAll('.decrease');
    const quantityInputs = document.querySelectorAll('.quantity');

    // 为每个增加按钮添加点击事件
    increaseButtons.forEach((button, index) => {
        button.addEventListener('click', function() {
            let currentQuantity = parseInt(quantityInputs[index].value);
            currentQuantity += 1;
            quantityInputs[index].value = currentQuantity;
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
        });
    });
</script>

</body>
</html>