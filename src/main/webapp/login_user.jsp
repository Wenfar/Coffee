<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>学生登录注册</title>
    <link rel="stylesheet" href="css/login_a.css">
    <script src="http://code.jquery.com/jquery-latest.js"></script>
    <style>
        body{
            background-image: url('picture/loginpt.jpg'); /* 替换为你的图片路径 */
        }
        h2 {
            text-align: center;
            color: #4b2f2b;
        }
    </style>
</head>
<body>
<div class="box">
    <div class="pre-box">
        <h1>用户登录</h1>
        <h2>winning coffee</h2>
        <div class="img-box">
            <img src="picture/logo.png" alt="">
        </div>
    </div>
    <div class="register-form">
        <div class="title-box">
            <h1>注册</h1>
        </div>
        <form action="register" method="post">
            <div class="imput-box">
                <input type="text" name="username" placeholder="用户名" required>
                <input type="password" name="password" placeholder="密码" required>
                <input type="password" name="confirmPassword" placeholder="确认密码" required>
                <input type="hidden" name="identify" value="user_identify">
            </div>
            <div class="btn-box">
                <button type="submit">注册</button>
            </div>
            <div class="imput-box">
                <p style="color: black"  onclick="mySwitch()">已有账号，去登录</p>
            </div>
        </form>
    </div>




    <div class="login-form">
        <div class="title-box">
            <h1>登录</h1>
        </div>
        <form action="login" method="post">
            <div class="imput-box">
                <input type="text" name="username" placeholder="用户名" required>
                <input type="password" name="password" placeholder="密码" required>
                <input type="hidden" name="identify" value="user_identify">
            </div>
            <div class="btn-box">
                <button type="submit">登录</button>
            </div>
            <div class="imput-box">
                <p style="color: black" onclick="mySwitch()">没有账号？去注册</p>
            </div>
        </form>
    </div>
</div>
<script>
    let flag = true;
    const mySwitch = () => {
        if (flag) {
            $(".pre-box").css("transform", "translateX(100%)");
            $(".pre-box").css("background-color", "#F9D96DFF");
            $(".img").attr("src", "./img/login.png");
        } else {
            $(".pre-box").css("transform", "translateX(0%)");
            $(".pre-box").css("background-color", "#F9D96DFF");
            $(".img").attr("src", "./img/login.png");
        }
        flag = !flag;
    };
</script>
<script type="text/javascript">
    function showError(message) {
        alert(message);
        window.location.href = 'login_admin.jsp';
    }
</script>
</body>
</html>
