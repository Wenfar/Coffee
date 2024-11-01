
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

<!-- JavaScript 判断逻辑 -->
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

<div class="slidershow middle">
    <div class="slides">
        <input type="radio" name="r" id="r1" checked>
        <input type="radio" name="r" id="r2">
        <input type="radio" name="r" id="r3">
        <input type="radio" name="r" id="r4">
        <input type="radio" name="r" id="r5">
<%--        <div class="slide s1">--%>
<%--            <img src="picture/bear.png" alt="">--%>
<%--        </div>--%>
<%--        <div class="slide">--%>
<%--            <img src="picture/big_logo.png" alt="">--%>
<%--        </div>--%>
<%--        <div class="slide">--%>
<%--            <img src="picture/hand.png" alt="">--%>
<%--        </div>--%>
<%--        <div class="slide">--%>
<%--            <img src="picture/men.png" alt="">--%>
<%--        </div>--%>
<%--        <div class="slide">--%>
<%--            <img src="picture/bear2.png" alt="">--%>
<%--        </div>--%>

        <div class="slide s1">
            <img src="https://elasticbeanstalk-us-east-1-238202045307.s3.us-east-1.amazonaws.com/bear.png?response-content-disposition=inline&X-Amz-Content-Sha256=UNSIGNED-PAYLOAD&X-Amz-Security-Token=IQoJb3JpZ2luX2VjEPP%2F%2F%2F%2F%2F%2F%2F%2F%2F%2FwEaCXVzLWVhc3QtMSJGMEQCIBn4xkVJZrDJF84XiY9UjeKnwywHLbO80GfWDNg%2FL8PzAiA25Tn6uTplvB92HfMcTzBEUM3ToHw1mOuD1VFiLjl5AyrOAwhsEAAaDDIzODIwMjA0NTMwNyIMbaTAHm65tu9YBuKiKqsDkXnZ41v3kqynS%2BJmFhZ05%2BQwZKOMqjISa4J18tJ%2B%2F6iZjDazlDFeA1BkXyKroi%2F%2FER70lDDPnIyViqKEFxmDa32SwuS5CocHnsn2i8dwPUuMgNeHE%2FmrsV%2FFRJva4OaVX9G51eJNL2OHuIjI922T%2FCCV87eZneMkkIa%2FXLteBh5oOGzOmgL%2FqwNcZBFfCAoUsLPRP%2BGGSzUxZKriSV6oDmbT%2FVMIBvHGDZLUTD9BcyphIsX4RJqruXtnBQs4ErewzwGdumvsU77EhSRGBN8nIs%2BZVa5wIJx3DFy9t%2FsntYykyXCCQA1C4eawW07zQX6mGKEA6fAT33f6OJGQe46MSKAnMRumdYA8%2F1MeSoSfoq%2Fw9Jcet3pvXnpbwjzmfFL5RqyDnk%2FxJzn9zFJam6XE4NjcqXe4N4mlRFrQINsDll3%2FYlAsSH%2BlCBaaHZcYoHYLEwSVRQW5X9%2FR8hfuDAkngKEdyLgQDtwjhA3d32WZbCOLUxthvGx%2FSjscY78qDcLBpkxfwxHPocu45s7LErq%2FURdP0TAtqyPMzi9DuXTKrpuQPg%2Fs3dVubkKZOTC2%2FYW5Bjq4ArVWC03H2p%2BgTYrE7JxkEb4Jr8Z%2BtJLUsAatTCEN0SFnumr6xTrbPFAdUpPtMpnEBcYl%2FRIMPXoXJDD3yhXgmdFhRjacpe9BlWaChb7peaZYCXFajKiwu9isNbhEnyxWDH%2FlkHKt3YJIC%2BVsCs8%2FJVHZg75cUvNnHtUwa9Lry5YHz54HTBJUox%2BjAp5VSaciw5BpRHyahBoQBNFP2F3C42UFB7%2F73e7ZgWtblD%2BBibZJwJkMGPs3yGfuwuAdVxcxCw9BleBeB6MF%2Bf3jSf0KdHaKUWDl9yO1via%2BQWePbokx8afj2oupRD4nWfRn37XrSkepilOJ%2B%2FUtk0duAeF2nhhSLJtB0dIh%2BfBk09jBBq6n7PR1msNvHNZ4ID4EWYZTETJ1GZbZMkQYijr91zYs3yKNlkr4HJJQcw%3D%3D&X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Credential=ASIATO5PSYN5QKXBYY6B%2F20241030%2Fus-east-1%2Fs3%2Faws4_request&X-Amz-Date=20241030T025032Z&X-Amz-Expires=43200&X-Amz-SignedHeaders=host&X-Amz-Signature=904d83369023b41b568ad09924fb4554fa265fbac3dab446033f61f4cbe61eb4" alt="">
        </div>
        <div class="slide">
            <img src="https://elasticbeanstalk-us-east-1-238202045307.s3.us-east-1.amazonaws.com/bear.png?response-content-disposition=inline&X-Amz-Content-Sha256=UNSIGNED-PAYLOAD&X-Amz-Security-Token=IQoJb3JpZ2luX2VjEPP%2F%2F%2F%2F%2F%2F%2F%2F%2F%2FwEaCXVzLWVhc3QtMSJGMEQCIBn4xkVJZrDJF84XiY9UjeKnwywHLbO80GfWDNg%2FL8PzAiA25Tn6uTplvB92HfMcTzBEUM3ToHw1mOuD1VFiLjl5AyrOAwhsEAAaDDIzODIwMjA0NTMwNyIMbaTAHm65tu9YBuKiKqsDkXnZ41v3kqynS%2BJmFhZ05%2BQwZKOMqjISa4J18tJ%2B%2F6iZjDazlDFeA1BkXyKroi%2F%2FER70lDDPnIyViqKEFxmDa32SwuS5CocHnsn2i8dwPUuMgNeHE%2FmrsV%2FFRJva4OaVX9G51eJNL2OHuIjI922T%2FCCV87eZneMkkIa%2FXLteBh5oOGzOmgL%2FqwNcZBFfCAoUsLPRP%2BGGSzUxZKriSV6oDmbT%2FVMIBvHGDZLUTD9BcyphIsX4RJqruXtnBQs4ErewzwGdumvsU77EhSRGBN8nIs%2BZVa5wIJx3DFy9t%2FsntYykyXCCQA1C4eawW07zQX6mGKEA6fAT33f6OJGQe46MSKAnMRumdYA8%2F1MeSoSfoq%2Fw9Jcet3pvXnpbwjzmfFL5RqyDnk%2FxJzn9zFJam6XE4NjcqXe4N4mlRFrQINsDll3%2FYlAsSH%2BlCBaaHZcYoHYLEwSVRQW5X9%2FR8hfuDAkngKEdyLgQDtwjhA3d32WZbCOLUxthvGx%2FSjscY78qDcLBpkxfwxHPocu45s7LErq%2FURdP0TAtqyPMzi9DuXTKrpuQPg%2Fs3dVubkKZOTC2%2FYW5Bjq4ArVWC03H2p%2BgTYrE7JxkEb4Jr8Z%2BtJLUsAatTCEN0SFnumr6xTrbPFAdUpPtMpnEBcYl%2FRIMPXoXJDD3yhXgmdFhRjacpe9BlWaChb7peaZYCXFajKiwu9isNbhEnyxWDH%2FlkHKt3YJIC%2BVsCs8%2FJVHZg75cUvNnHtUwa9Lry5YHz54HTBJUox%2BjAp5VSaciw5BpRHyahBoQBNFP2F3C42UFB7%2F73e7ZgWtblD%2BBibZJwJkMGPs3yGfuwuAdVxcxCw9BleBeB6MF%2Bf3jSf0KdHaKUWDl9yO1via%2BQWePbokx8afj2oupRD4nWfRn37XrSkepilOJ%2B%2FUtk0duAeF2nhhSLJtB0dIh%2BfBk09jBBq6n7PR1msNvHNZ4ID4EWYZTETJ1GZbZMkQYijr91zYs3yKNlkr4HJJQcw%3D%3D&X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Credential=ASIATO5PSYN5QKXBYY6B%2F20241030%2Fus-east-1%2Fs3%2Faws4_request&X-Amz-Date=20241030T025032Z&X-Amz-Expires=43200&X-Amz-SignedHeaders=host&X-Amz-Signature=904d83369023b41b568ad09924fb4554fa265fbac3dab446033f61f4cbe61eb4" alt="">
        </div>
        <div class="slide">
            <img src="https://elasticbeanstalk-us-east-1-238202045307.s3.us-east-1.amazonaws.com/bear.png" alt="">
        </div>
        <div class="slide">
            <img src="https://elasticbeanstalk-us-east-1-238202045307.s3.us-east-1.amazonaws.com/bear.png" alt="">
        </div>
        <div class="slide">
            <img src="https://elasticbeanstalk-us-east-1-238202045307.s3.us-east-1.amazonaws.com/bear.png?response-content-disposition=inline&X-Amz-Content-Sha256=UNSIGNED-PAYLOAD&X-Amz-Security-Token=IQoJb3JpZ2luX2VjEPP%2F%2F%2F%2F%2F%2F%2F%2F%2F%2FwEaCXVzLWVhc3QtMSJGMEQCIBn4xkVJZrDJF84XiY9UjeKnwywHLbO80GfWDNg%2FL8PzAiA25Tn6uTplvB92HfMcTzBEUM3ToHw1mOuD1VFiLjl5AyrOAwhsEAAaDDIzODIwMjA0NTMwNyIMbaTAHm65tu9YBuKiKqsDkXnZ41v3kqynS%2BJmFhZ05%2BQwZKOMqjISa4J18tJ%2B%2F6iZjDazlDFeA1BkXyKroi%2F%2FER70lDDPnIyViqKEFxmDa32SwuS5CocHnsn2i8dwPUuMgNeHE%2FmrsV%2FFRJva4OaVX9G51eJNL2OHuIjI922T%2FCCV87eZneMkkIa%2FXLteBh5oOGzOmgL%2FqwNcZBFfCAoUsLPRP%2BGGSzUxZKriSV6oDmbT%2FVMIBvHGDZLUTD9BcyphIsX4RJqruXtnBQs4ErewzwGdumvsU77EhSRGBN8nIs%2BZVa5wIJx3DFy9t%2FsntYykyXCCQA1C4eawW07zQX6mGKEA6fAT33f6OJGQe46MSKAnMRumdYA8%2F1MeSoSfoq%2Fw9Jcet3pvXnpbwjzmfFL5RqyDnk%2FxJzn9zFJam6XE4NjcqXe4N4mlRFrQINsDll3%2FYlAsSH%2BlCBaaHZcYoHYLEwSVRQW5X9%2FR8hfuDAkngKEdyLgQDtwjhA3d32WZbCOLUxthvGx%2FSjscY78qDcLBpkxfwxHPocu45s7LErq%2FURdP0TAtqyPMzi9DuXTKrpuQPg%2Fs3dVubkKZOTC2%2FYW5Bjq4ArVWC03H2p%2BgTYrE7JxkEb4Jr8Z%2BtJLUsAatTCEN0SFnumr6xTrbPFAdUpPtMpnEBcYl%2FRIMPXoXJDD3yhXgmdFhRjacpe9BlWaChb7peaZYCXFajKiwu9isNbhEnyxWDH%2FlkHKt3YJIC%2BVsCs8%2FJVHZg75cUvNnHtUwa9Lry5YHz54HTBJUox%2BjAp5VSaciw5BpRHyahBoQBNFP2F3C42UFB7%2F73e7ZgWtblD%2BBibZJwJkMGPs3yGfuwuAdVxcxCw9BleBeB6MF%2Bf3jSf0KdHaKUWDl9yO1via%2BQWePbokx8afj2oupRD4nWfRn37XrSkepilOJ%2B%2FUtk0duAeF2nhhSLJtB0dIh%2BfBk09jBBq6n7PR1msNvHNZ4ID4EWYZTETJ1GZbZMkQYijr91zYs3yKNlkr4HJJQcw%3D%3D&X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Credential=ASIATO5PSYN5QKXBYY6B%2F20241030%2Fus-east-1%2Fs3%2Faws4_request&X-Amz-Date=20241030T025032Z&X-Amz-Expires=43200&X-Amz-SignedHeaders=host&X-Amz-Signature=904d83369023b41b568ad09924fb4554fa265fbac3dab446033f61f4cbe61eb4" alt="">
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
<div class="contentone">
    <div class="item">
        <img src="picture/Gaoxiao.png">
        <div class="textone">高效</div>
        <div class="texttwo">高效网课，学习加速站！</div>
    </div>
    <div class="item">
        <img src="picture/Gongping.png">
        <div class="textone">公平</div>
        <div class="texttwo">每一分努力，均获公平对待，让考试见证您的真实才华！</div>
    </div>
    <div class="item">
        <img src="picture/Kaifang.png">
        <div class="textone">开放</div>
        <div class="texttwo">"笔记分享，开放包容，思想无界！"</div>
    </div>
</div>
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
        <div class="introduct">
            <img src="picture/Liwenfang.jpg">
            <div class="aaa">
                <div class="introtextone">李文芳</div>
                <div class="introtexttwo">名师介绍：主要负责“个人中心”界面的信息查询、学生考试系统（考试概览、考试详情、考试结果）、教师考试系统（查看题库详情、添加题库至我的试卷）。</div>
            </div>
        </div>
        <div class="introduct">
            <img src="picture/Tanlaoshi.jpg">
            <div class="aaa">
                <div class="introtextone">谭老师</div>
                <div class="introtexttwo">名师介绍：西财24暑期实训3班班主任，认真负责，专业知识扎实，非常耐心地帮助同学们解决各种bug！</div>
            </div>
        </div>
    </div>
</div>
<div class="subject">
    <div class="text">精品课程</div>
    <div class="subjectone">
        <a href="https://www.icourse163.org/course/SWUFE-1003020009?from=searchPage&outVendor=zw_mooc_pcssjg_">
            <img src="picture/Kecheng.png">
        </a>
        <div class="subjecttextone">互联网金融</div>
        <div class="subjecttexttwo">帅青红</div>
        <div class="subjecttextfour">教授</div>
        <div class="subjecttextthree">课程概述</div>
        <div class="subjecttextfive">《互联网金融》以银行金融机构和非金融支付企业的互联网金融服务为研究对象，包括互联网金融基础、互联网金融业务与互联网金融管理三部分。</div>
    </div>
    <div class="subjectone">
        <a href="https://www.icourse163.org/course/SCU-1207125815?from=searchPage&outVendor=zw_mooc_pcssjg_">
            <img src="picture/Jinrongzichan.png">
        </a>
        <div class="subjecttextone">金融资产定价</div>
        <div class="subjecttexttwo">徐子尧</div>
        <div class="subjecttextfour">教授</div>
        <div class="subjecttextthree">课程概述</div>
        <div class="subjecttextfive">金融资产的定价是金融理论中最重要的问题之一，也是金融学课程体系的一个重要组成部分。本课程着力于讲述资金的时间价值、风险的量化管理、各类金融资产的价值分析以及金融资产投资组合的构建。</div>
    </div>
    <div class="subjectone">
        <a href="https://www.icourse163.org/spoc/course/SWUFE-1002673003?from=searchPage&outVendor=zw_mooc_pcssjg_">
            <img src="picture/Shuishouxue.png">
        </a>
        <div class="subjecttextone">税收学</div>
        <div class="subjecttexttwo">郝晓薇</div>
        <div class="subjecttextfour">教授</div>
        <div class="subjecttextthree">课程概述</div>
        <div class="subjecttextfive">本课程旨在从理论与实务两个视角，全面而基础地介绍国家税收相关内容。通过本课程的学习，可以了解和掌握税收的概念与特征、原则与效应、负担与转嫁等基础理论及我国目前税种制度。</div>
    </div>
</div>
<div class="collegue">
    <div class="text">合作学院</div>
    <a href="https://jinrong.swufe.edu.cn/index.htm">
        <img src="picture/Jinrong.png">
    </a>
    <a href="https://it.swufe.edu.cn/">
        <img src="picture/Jisuanji.png">
    </a>
    <a href="https://gs.swufe.edu.cn/">
        <img src="picture/MBA.png">
    </a>
    <a href="https://dids.swufe.edu.cn/">
        <img src="picture/Telahua.png">
    </a>
</div>
<footer class="footer">
    &copy; 2024 “试金石”——金融学习平台
</footer>
</body>
</html>