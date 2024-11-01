<%@ page import="java.sql.Connection" %>
<%@ page import="com.qst.util.JDBCUtil" %>
<%@ page import="java.sql.ResultSet" %>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>商品浏览</title>
    <link href="css/market.css" type="text/css" rel="stylesheet" />
</head>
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
        <li><a href="#" id="marketLink">商品</a><i class="fas fa-caret-down"></i></li>
        <li><a href="#" id="cartLink">购物车</a></li>
        <% if (username == null) { %>
        <li>
            <button id="loginRegisterButton" type="button">登录/注册</button>
            <script>
                document.getElementById('loginRegisterButton').addEventListener('click', function() {
                    window.location.href = 'login.jsp';
                });
            </script>
        </li>
        <% } else { %>
        <li>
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
        window.location.href = 'market.jsp';
        <% } else { %>
        alert('请先登录！');
        window.location.href = 'login.jsp';
        <% } %>
    });
    document.getElementById('cartLink').addEventListener('click', function(e) {
        <% if (username != null) { %>
        window.location.href = '/coffee/showItems';
        <% } else { %>
        alert('请先登录！');
        window.location.href = 'login.jsp';
        <% } %>
    });
</script>

<div class="container">
    <div class="qqqq">
        <div class="sidebar">
            <%while (rs1.next()){%>
            <ul>
                <li><a href="market.jsp?item_category=<%=rs1.getString("item_category")%>"><%=rs1.getString("item_category")%></a> </li>
            </ul>  <%}%>
        </div>
    </div>

    <div class="subjectq">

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
        <div class="subjectoneq">
            <img src="picture/<%=rs2.getString("item_image")%>" style="width: 300px; height: auto;">
            <div class="subjecttextone"><%=rs2.getString("item_name")%></div>
            <div class="subjecttexttwo">￥<%=rs2.getFloat("item_price")%></div>
            <div class="subjecttextfive">库存<%=rs2.getString("item_stock")%></div>
            <div class="subjecttextfive"><%=rs2.getString("item_describtion")%></div>
            <form action="addToCarServlet" method="post">
                <div class="buy_quantity">
                    <button type="button" class="decrease" data-item-id="<%= rs2.getInt("item_id") %>">-</button>
                    <input type="text" name="quantity" class="quantity" id="quantity_<%= item_id %>" value="0">
                    <button type="button" class="increase" data-item-id="<%= rs2.getInt("item_id") %>">+</button><br>
                    <button type="submit" class="addToCar" data-item-id="<%= rs2.getInt("item_id") %>"
                            <%= isAdded ? " disabled" : "" %> >
                        <%= isAdded ? "已加入购物车" : "加入购物车" %>
                    </button>
                    <input type="hidden" name="item_id" value="<%= rs2.getInt("item_id") %>">
                </div>
            </form>
        </div>
            <%}%>

    </div>

</div>

<script>
    document.querySelectorAll('.decrease').forEach(button => {
        button.addEventListener('click', function() {
            const itemId = this.getAttribute('data-item-id');
            const quantityInput = document.getElementById('quantity_' + itemId);
            let currentQuantity = parseInt(quantityInput.value);
            if (currentQuantity > 0) {
                quantityInput.value = currentQuantity - 1;
            }
        });
    });

    document.querySelectorAll('.increase').forEach(button => {
        button.addEventListener('click', function() {
            const itemId = this.getAttribute('data-item-id');
            const quantityInput = document.getElementById('quantity_' + itemId);
            let currentQuantity = parseInt(quantityInput.value);
            quantityInput.value = currentQuantity + 1;
        });
    });
</script>
</body>
</html>
