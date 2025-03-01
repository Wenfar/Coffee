
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>首页</title>
</head>
<link href="css/main.css" type="text/css" rel="stylesheet" />
<body>
<%
    // 检查是否有登录的用户
    session = request.getSession(false);
    String username = null;
    if (session != null) {
        username = (String) session.getAttribute("username");
    }
%>
<div class="menu-bar">
    <h1 class="logo">winning coffee</h1>
    <ul>
        <li><a href="index.jsp">首页</a></li>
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

<div class="slidershow middle">    <div class="slides">
        <input type="radio" name="r" id="r1" checked>
        <input type="radio" name="r" id="r2">
        <input type="radio" name="r" id="r3">
        <input type="radio" name="r" id="r4">
        <input type="radio" name="r" id="r5">

        <div class="slide s1">
            <img src="picture/index1.png" alt="">
        </div>
        <div class="slide">
            <img src="picture/index2.png" alt="">
        </div>
        <div class="slide">
            <img src="picture/index3.png" alt="">
        </div>
        <div class="slide">
            <img src="picture/index4.png" alt="">
        </div>
        <div class="slide">
            <img src="picture/index5.png" alt="">
        </div>

    </div>
    <div class="navigation">
        <label for="r1" class="bar"></label>
        <label for="r2" class="bar"></label>
        <label for="r3" class="bar"></label>
        <label for="r4" class="bar"></label>
        <label for="r5" class="bar"></label>
    </div>
</div>
<script>
    document.addEventListener('DOMContentLoaded', function () {
        var slides = document.querySelectorAll('.slide');
        var radios = document.querySelectorAll('input[name="r"]');
        var totalSlides = slides.length;
        var currentSlide = 0;
        function showNextSlide() {
            slides[currentSlide].classList.remove('active');
            radios[currentSlide].checked = false;
            currentSlide = (currentSlide + 1) % totalSlides;
            slides[currentSlide].classList.add('active');
            radios[currentSlide].checked = true;
        }
        // 设置定时器，每5秒切换一次轮播图
        setInterval(showNextSlide, 2500);
        // 初始化第一个幻灯片为活动状态
        slides[currentSlide].classList.add('active');
    });
</script>

<div class="teacher">
    <div class="text">名师推荐</div>
    <div class="intro">
        <div class="introduct">
            <img src="picture/Huangzhi.jpg">
            <div class="aaa">
                <div class="introtextone">黄智</div>
                <div class="introtexttwo">名师介绍：本项目小组组长，团结带领大家顺利完成Web开发。主要负责分配小组各任务的分配，负责登录页面的设计和功能的实现，项目材料的总结。</div>
            </div>
        </div>
        <div class="introduct">
            <img src="picture/Zhouyujie.jpg">
            <div class="aaa">
                <div class="introtextone">周宇洁</div>
                <div class="introtexttwo">名师介绍：主要负责数据库表单的构思与搭建、课程分类界面的实现，收藏和删除我的课程功能以及教师端四种不同类型题目的出题功能、以及最后的代码整合。</div>
            </div>
        </div>
    </div>
    <div class="intro">
        <div class="introduct">
            <img src="picture/Fanyuming.jpg">
            <div class="aaa">
                <div class="introtextone">范誉铭</div>
                <div class="introtexttwo">名师介绍：主要负责网站前端UI全局设计，完成学生、教师和后台页面的各功能的交互展示，与后端开发同学高效协作，确保功能完善且运行流畅，以提升用户体验，代码整合后完成网站样式的修正工作。</div>
            </div>
        </div>
        <div class="introduct">
            <img src="picture/changyimin.jpg">
            <div class="aaa">
                <div class="introtextone">常艺敏</div>
                <div class="introtexttwo">名师介绍：主要负责考试系统网页的后台管理功能开发。 具体工作内容包括 用户管理、课程管理、知识点管理、题库管理、班级管理信息的后台增删改查。</div>
            </div>
        </div>
    </div>
    <div class="intro">
        <div class="introduct">
            <img src="picture/Fanyuming.jpg">
            <div class="aaa">
                <div class="introtextone">范誉铭</div>
                <div class="introtexttwo">名师介绍：主要负责网站前端UI全局设计，完成学生、教师和后台页面的各功能的交互展示，与后端开发同学高效协作，确保功能完善且运行流畅，以提升用户体验，代码整合后完成网站样式的修正工作。</div>
            </div>
        </div>
        <div class="introduct">
            <img src="picture/changyimin.jpg">
            <div class="aaa">
                <div class="introtextone">常艺敏</div>
                <div class="introtexttwo">名师介绍：主要负责考试系统网页的后台管理功能开发。 具体工作内容包括 用户管理、课程管理、知识点管理、题库管理、班级管理信息的后台增删改查。</div>
            </div>
        </div>
    </div>
    <div class="intro">

    </div>
</div>

<div class="subject">
    <div class="text">特色周边</div>
    <div class="subjectone">
        <img src="picture/index11.png">
        <div class="subjecttextthree">小熊造型综合曲奇饼干</div>
    </div>
    <div class="subjectone">
        <img src="picture/index12.png">
        <div class="subjecttextthree">圣诞倒数礼物</div>
    </div>
    <div class="subjectone">
        <img src="picture/index13.png">
        <div class="subjecttextthree">时尚联合周边</div>
    </div>
</div>
<footer class="footer">
    &copy; winning coffee 联系我们：19982076052
</footer>

</body>
</html>