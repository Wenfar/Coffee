<%@ page import="java.sql.Connection" %>
<%@ page import="com.qst.util.JDBCUtil" %>
<%@ page import="java.sql.ResultSet" %>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<html>
<head>
    <title>添加商品</title>
</head>
<link href="css/main.css" type="text/css" rel="stylesheet" />
<link href="css/add_item.css" type="text/css" rel="stylesheet" />
<link href="css/market.css" type="text/css" rel="stylesheet" />
<body>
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
    String sql = "SELECT DISTINCT item_category FROM menu";
    ResultSet rs1;
    PreparedStatement stm1;
    stm1 = conn.prepareStatement(sql);
    rs1 = stm1.executeQuery();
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
        window.location.href = '/coffee/admin.jsp';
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
</div>
<div class="form-container">
    <h2>添加商品</h2>
    <form action="addItemAdmin" method="post" enctype="multipart/form-data">

        <div class="form-group">
            <label for="item_name">商品名称：</label>
            <input type="text" name="item_name" id="item_name" required>
        </div>
        <div class="form-group">
            <label for="item_price">商品价格：</label>
            <input type="text" name="item_price" id="item_price" required>
        </div>

        <div class="form-group">
            <label for="item_stock">商品库存：</label>
            <input type="text" name="item_stock" id="item_stock" required>
        </div>
        <div class="form-group">
            <label for="item_describtion">商品描述：</label>
            <input type="text" name="item_describtion" id="item_describtion" required>
        </div>
        <div class="form-group">
            <label for="item_category">选择现有商品分类：</label>
            <select name="item_category" id="item_category" onchange="toggleNewCategory()">
                <option value="">-- 请选择 --</option>
                <%
                    while (rs1.next()) {
                %>
                <option value="<%= rs1.getString("item_category") %>"><%= rs1.getString("item_category") %></option>
                <%
                    }
                %>
            </select>
            <label for="new_category">或添加新的分类名称：</label>
            <input type="text" name="new_category" id="new_category" placeholder="输入新的分类名称" required>
        </div>
        <div class="form-group">
            <label for="item_image">商品图片：</label>
            <input type="file" name="item_image" id="item_image" accept="image/*" required>
        </div>
        <button type="submit">添加商品</button>
    </form>
</div>

<script>
    function toggleNewCategory() {
        var categorySelect = document.getElementById('item_category');
        var newCategoryInput = document.getElementById('new_category');

        if (categorySelect.value) {
            newCategoryInput.required = false; // 不再强制要求输入
            newCategoryInput.value = ""; // 清空输入框
        } else {
            newCategoryInput.required = true; // 强制要求输入
        }
    }
</script>





</body>
</html>
