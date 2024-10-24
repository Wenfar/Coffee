<%@ page import="java.sql.Connection" %>
<%@ page import="com.qst.util.JDBCUtil" %>
<%@ page import="java.sql.ResultSet" %>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>商品浏览</title>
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
    String sql1 = "SELECT DISTINCT item_category FROM menu;";
    String sql2 = "SELECT * FROM menu where item_category = ?";
    ResultSet rs1,rs2;
    PreparedStatement stm1,stm2;
    stm1 = conn.prepareStatement(sql1);
    stm2 = conn.prepareStatement(sql2);
    stm2.setString(1, i_category);
    rs1 = stm1.executeQuery();
    rs2 = stm2.executeQuery();
    String error = request.getParameter("error");
    String itemIdWithError = request.getParameter("item_id");
%>


<div class="menu-bar">
    <h1 class="logo">lucking coffee</h1>
    <ul>
        <li><a href="index.jsp">首页</a></li>
        <!-- 根据是否登录决定跳转 ,把 market.jsp 链接改成 #，防止在点击时默认跳转。-->
        <li><a href="#" id="marketLink">商品</a><i class="fas fa-caret-down"></i></li>
        <li><a href="#" id="cartLink">购物车</a></li>
        <%--        <li><a href="market.jsp">商品</a><i class="fas fa-caret-down"></i></li>--%>
        <%--        <li><a href="first.jsp">购物车</a></li>--%>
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

<div class="container">
    <div class="qqq">
        <div class="sidebar">
            <%while (rs1.next()){%>
            <ul>
                <li><a href="market.jsp?item_category=<%=rs1.getString("item_category")%>"><%=rs1.getString("item_category")%></a> </li>
            </ul>  <%}%>
        </div>
    </div>
    <div class="subject">
        <div class="subjectone">
            <%
                while (rs2.next()) {
                    String item_id = String.valueOf(rs2.getInt("item_id"));
                    boolean isAdded = session.getAttribute("item_added_" + item_id) != null;
                    if (error != null && error.equals("exists") && itemIdWithError != null && itemIdWithError.equals(item_id)) {
            %>
            <script>
                alert('该商品已存在订单中');
            </script>
            <% } %>
            <img src="<%=rs2.getString("item_image")%>">
            <div class="subjecttextone"><%=rs2.getString("item_name")%></div>
            <div class="subjecttexttwo">￥<%=rs2.getFloat("item_price")%></div>
            <div class="subjecttextfive">库存<%=rs2.getString("item_stock")%></div>
            <div class="subjecttextfive"><%=rs2.getString("item_describtion")%></div>
            <form action="addToCarServlet" method="post">
            <div class="buy_quantity">
                <button type="button" id="decrease">-</button>
                <input type="text" name="quantity" id="quantity" value="0">
                <button type="button" id="increase">+</button></br>
                <button type="submit" id="addToCar" data-item-id="<%= rs2.getInt("item_id") %>"
                    <%= isAdded ? " disabled" : "" %>>
                    <%= isAdded ? "已加入购物车" : "加入购物车" %>
                </button>
                <input type="hidden" name="item_id" id="item_id" value="<%= rs2.getInt("item_id") %>">
            </div>
            </form>
            <%}%>
        </div>
    </div>

</div>

<script>
    // 获取按钮和输入框元素
    const decreaseButton = document.getElementById('decrease');
    const increaseButton = document.getElementById('increase');
    const quantityInput = document.getElementById('quantity');
    // const addTocarButton = document.getElementById('addToCar');
    // 定义一个函数来更新数量
    function updateQuantity(value) {
        let currentQuantity = parseInt(quantityInput.value);
        currentQuantity += value;
        // 确保数量不会小于0
        if (currentQuantity < 0) {
            currentQuantity = 0;
        }
        quantityInput.value = currentQuantity;
    }
    //定义一个函数将商品加入购物车
    // 为增加、减少按钮添加点击事件监听器
    increaseButton.addEventListener('click', function() {
        updateQuantity(1);});
    decreaseButton.addEventListener('click', function() {
        updateQuantity(-1);
    });
    document.addEventListener('DOMContentLoaded', function() {
        const addToCarButton = document.getElementById('addToCar');
        if (addToCarButton.disabled) {
            addToCarButton.onclick = function(event) {
                event.preventDefault();
            };
        }
    });


</script>
</body>
</html>
