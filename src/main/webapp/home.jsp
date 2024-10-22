<%--
  Created by IntelliJ IDEA.
  User: 86134
  Date: 2024/7/15
  Time: 9:40
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>首页</title>
</head>
<style>
:root{
	--color-primary: #ffffff;
	--color-white: #757474;
	--color-black: #eace7b;
	--color-black-1:#212b38;
	--color-orange: #6c6a6a;
}
*{
	margin:0;
	padding:0;
	box-sizing:border-box;
}
body{
	font-family:sans-serif;
	margin:0;
	padding:0;
}
.logo{
	color:var(--color-orange);
	font-size:60px;
}
.menu-bar{
	background-color:var(--color-black);
	height:93px;
	width:100%;
	display:flex;
	justify-content:space-between;
	align-items:center;
	padding:0 5%;
	position: fixed;
	top: 0; /* 确保菜单栏位于屏幕顶部 */
    z-index: 1000; /* 确保菜单栏在其他内容之上 */
}
.menu-bar ul{
	list-style:none;
	display:flex;
}
.menu-bar ul li{
	padding:18px 30px;
	position:relative;
	line-height:1.9;
}
.menu-bar ul li a{
	font-size:23px;
	color:var(--color-white);
	text-decoration:none;
	transition:all 0.3s;
}
.menu-bar ul li button {
    font-size: 20px;
    padding: 1px 18px; /* 按钮内边距 */
    border: none; /* 去除边框 */
    background-color: #e0cc9b; /* 背景颜色 */
    color: #757474FF; /* 文字颜色 */
    cursor: pointer; /* 光标样式为手型 */
    border-radius: 25px; /* 圆角 */
    transition: background-color 0.3s ease; /* 过渡效果 */
	line-height: 2;
    /* 阴影效果 */
    box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
}
.menu-bar ul li button:hover {
    background-color: #ffffff; /* 鼠标悬停时的背景颜色 */
}
.menu-bar ul li button:focus {
    outline: none; /* 去除聚焦时的边框 */
    box-shadow: 0 0 0 3px rgb(255, 255, 255); /* 添加聚焦时的阴影效果 */
}
.menu-bar ul li a:hover{
	color:var(--color-primary);
}
.menu-bar ul li img{
	display: flex;
    width: 50px;
    border-radius: 50%; /* 将边框半径设置为50%，从而创建圆形 */
    border: 2px solid #a98f4b; /* 添加2px宽度的黑色边框 */
	margin-left: -45px;
}
.fas{
	float:right;
	margin-left:10px;
	padding-top:3px;
}
.menu-bar ul li:hover .dropdown-menu ul{
	display:block;
	margin:15px;
}
.menu-bar ul li:hover .dropdown-menu ul li{
	width:120px;
	padding:10px;
}
.slidershow{
	margin-top: 83px;
	width:100%;
	height:750px;
	overflow:hidden;
}
.middle{
	position:absolute;
	top:37%;
	left:50%;
	transform:translate(-50%,-50%);
}
.navigation{
	position:absolute;
	bottom:20px;
	left:50%;
	transform:translatex(-50%);
	display:flex;
}
.bar{
	width:5px;
	height:1px;
	border:5px solid #fff;
	margin:3px;
	cursor:pointer;
	transition:0.4s;
}
.bar:hover{
	background:#fff;
}
input[name="r"]{
	position:absolute;
	visibility:hidden;
}
.slides{
	width:500%;
	height:100%;
	display:flex;
}
.slide{
	width:20%;
	transition:0.6s;
}
.slide img{
	width:100%;
	height:100%;
}
#r1:checked~.s1{
	margin-left:0;
}
#r2:checked~.s1{
	margin-left:-20%;
}
#r3:checked~.s1{
	margin-left:-40%;
}
#r4:checked~.s1{
	margin-left:-60%;
}
#r5:checked~.s1{
	margin-left:-80%;
}
.contentone {
    display: flex;
    justify-content: space-around; /* 让项目在容器中平均分布 */
    align-items: flex-start; /* 垂直方向上对齐到顶部 */
    padding-top: 820px; /* 可选：设置顶部内边距 */
	background-color: rgba(245, 243, 243, 0.41);
	padding-bottom: 40px;
}
.item {
    text-align: center;
    flex: 1; /* 让每个项目平均占据空间 */
    position: relative;
}
.item img {
    width: 80px; /* 设置图片宽度 */
    display: block; /* 去掉图片默认的行内间距 */
	margin: 40px auto; /* 水平居中 */
}
.textone {
	font-size: 35px;
	font-style: normal;
	padding-bottom: 50px;
}
.texttwo {
    position: absolute;
    bottom: 10px;
    left: 0;
    width: 100%;
    padding-: -35px;
	font-size: 20px;
    box-sizing: border-box; /* 让 padding 不会影响到宽度 */
}
.teacher {
	padding-left: 20px;
    padding-top: 35px;
    padding-bottom: 20px; /* 可选：添加内边距示例 */
}
.text {
	text-align: center; /* 文字居中 */
    font-size: 40px;
    font-style: normal;
	width: 100%;
	font-weight: bold;
}
.introduct{
	padding-left:50px;
	display: flex; /* 使用 Flexbox 布局 */
    flex-wrap: wrap; /* 允许换行 */
    margin-top: 30px; /* 顶部外边距 */
    padding-bottom: 16px;
}
.intro {
    display: flex; /* 使用 Flexbox 布局 */
    flex-wrap: wrap; /* 允许换行 */
    margin-top: 40px; /* 顶部外边距 */
    padding-bottom: 16px;
	margin-left: 80px;
}
.aaa{
	width: 500px;
	margin-left: 20px;
}
.intro img {
    width: 150px; /* 设置图片宽度 */
    margin-right: 5px; /* 图片和文字之间的间距 */
}

.introtextone {
    font-size: 26px;
    font-style: normal;
}
.introtexttwo {
    font-size: 18px;
    font-style: normal;
	padding-top: 10px;
}
.subject {
    display: flex;  /* 使用 Flexbox 布局 */
    justify-content: space-between;  /* 水平方向均匀分布 */
    flex-wrap: wrap;  /* 如果空间不够，自动换行 */
	background-color: rgba(245, 243, 243, 0.41);
	padding: 40px;
}
.subjectone {
    width: 420px;
    margin-top: 45px;  /* 上边距，根据需要调整 */
    padding-left: 35px;
	margin-right: 20px;
    border: 2px solid #e7e4e4; /* 设置边框为2px宽度的实线，颜色为深灰色 */
    border-radius: 12px; /* 添加圆角边框 */
    box-shadow: 0 0 10px rgba(122, 118, 118, 0.1); /* 添加阴影效果 */
	cursor: pointer; /* 光标样式为手型 */
}
.subjectone img {
    width: 350px;
    height: 200px;  /* 高度自适应 */
	margin-top: 30px;
}
.subjecttextone{
	margin-top: 5px;
	font-size: 32px;
	font-style: normal;
	padding-left: 5px;
}
.subjecttexttwo{
	display: inline-block;
	margin-top: 5px;
	font-size: 24px;
	font-style: normal;
	color: #353a3f;
	padding-left: 5px;
}
.subjecttextthree{
	margin-top: 5px;
	font-size: 20px;
	font-style: normal;
	margin-bottom: 10px;
	color: #5b5858;
	padding-left: 8px;
}
.subjecttextfour{
	display: inline-block;
	color: #4a4b4b;
	font-size: 13px;
	padding-left: 5px;
}
.subjecttextfive{
	margin-top: 5px;
	font-size: 15px;
	font-style: normal;
	margin-bottom: 30px;
	padding-left: 8px;
}
.collegue {
    display: flex; /* 使用 Flexbox 布局 */
    flex-wrap: wrap; /* 允许换行 */
    margin-top: 50px; /* 顶部外边距 */
    padding-bottom: 30px;
    justify-content: center; /* 水平居中对齐 */
}

.collegue a img {
    padding: 25px;
	height: 220px;
	cursor: pointer; /* 光标样式为手型 */
}
.footer {
    background-color: #333;
    color: #fff;
    text-align: center;
    padding: 10px 0;
    margin-top: 20px;
}
</style>
<body>

<%
	String identify = (String) session.getAttribute("identify");
	String uid = session.getAttribute("id").toString(); // 获取用户 ID
	String s1 = "userProfile.jsp"; // 普通用户个人中心页面
	String s2 = "adminProfile.jsp?uid="; // 管理员个人中心页面，带参数
	String s3 = "otherProfile.jsp?uid="; // 假设 identify == 3 的情况下页面
//	session = request.getSession();
//	Long uid = (Long) session.getAttribute("uid");
//	int identify = (int) session.getAttribute("identify");
//	String s1 = "/users/list?uid=";
//	String s2 = "/teacher_center?uid=";
//	String s3 = "/center?uid=";
%>


<div class="menu-bar">
	<h1 class="logo">Touchstone FinEdu</h1>
	<ul>
		<li><a href="home.jsp">首页</a></li>
		<li><a href="index.jsp">课程分类</a><i class="fas fa-caret-down"></i>

		</li>
		<li>
<%--			<button type="button" onclick="window.location.href='<%= identify.equals("user_identify")? s1: (identify.equals("admin_identify") ? s2+uid : (identify == 3 ? s3+uid : "")) %>';">个人中心</button>--%>
	<!--普通用户跳转到 s1,identify.equals("admin_identify")：管理员跳转到 s2 + uid。identify.equals("3")：假设 identify == 3，跳转到 s3 + uid。-->
	<button type="button"
			onclick="window.location.href='<%= identify.equals("user_identify") ? s1 : (identify.equals("admin_identify") ? s2 + uid : (identify.equals("3") ? s3 + uid : "")) %>';">
		个人中心
	</button>
		</li>
		<li>
			<button type="button"  onclick="window.location.href='/login.jsp'">退出登录</button>        </li>
		</li>
        <li>
            <img src="picture/Jiaobiao.png">
        </li>
	</ul>
</div>
<div class="slidershow middle">
	<div class="slides">
		<input type="radio" name="r" id="r1" checked>
		<input type="radio" name="r" id="r2">
		<input type="radio" name="r" id="r3">
		<input type="radio" name="r" id="r4">
		<input type="radio" name="r" id="r5">
		<div class="slide s1">
			<img src="https://ts1.cn.mm.bing.net/th/id/R-C.d1a94ec4590252fab95321b6f56ae6a7?rik=epwNnx3%2fDfoQhw&riu=http%3a%2f%2fwww.hbzkjy.com%2fuploads%2f20190525%2fd1a94ec4590252fab95321b6f56ae6a7.jpg&ehk=zF7ckkLZsuMLIey5zj4ump%2b9%2f0Kz6Ww4zXEt8lEukEY%3d&risl=&pid=ImgRaw&r=0" alt="">
		</div>
		<div class="slide">
			<img src="https://ts1.cn.mm.bing.net/th/id/R-C.d4d76ecf39e9c447667bca2a411a16f1?rik=jZvxETLHCtpP9g&riu=http%3a%2f%2fs2.yinghuaonline.com%2frepositry%2fcoursepic%2fi%2f1607%2f4%2f8abe96bf7a4d44b6bb6d394d75f592a9.jpg&ehk=nbc5xNbq1bTDbI1P4wuvo978IjGnBz6dkYiV1NoFls0%3d&risl=&pid=ImgRaw&r=0" alt="">
		</div>
		<div class="slide">
			<img src="https://tstatic.rongshiedu.cn/upload/0/yzl/common/2023101611/42f5db9af368cf0a7d2197e2e138651e_png/pc/large.png" alt="">
		</div>
		<div class="slide">
			<img src="https://webms2.xhd.cn/u/cms/qingdao/202110/25160252rmbe.jpg" alt="">
		</div>
		<div class="slide">
			<img src="https://img.zcool.cn/community/0102665cba806ca801208f8bdb6473.jpg@2o.jpg" alt="">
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
