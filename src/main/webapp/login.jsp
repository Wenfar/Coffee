<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>登录选择</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-image: url('picture/loginpt.jpg'); /* 替换为你的图片路径 */
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
            background-color: #eace7b;

        }
        /*.container {*/
        /*    text-align: center;*/
        /*    background: white;*/
        /*    padding: 30px;*/
        /*    border-radius: 10px;*/
        /*    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);*/
        /*}*/
        .logo {
            margin-bottom: 20px;
        }
        .main-title {
            font-size: 30px;
            font-weight: bold;
            color: #4b2f2b;
            margin: 10px 0;
        }
        .sub-title {
            font-size: 20px;
            color: #4b2f2b;
            margin-bottom: 20px;
        }
        h2 {
            margin-bottom: 20px;
            color: #4b2f2b;
        }
        .button {
            display: inline-block;
            margin: 10px;
            padding: 10px 20px;
            font-size: 16px;
            color: white;
            background-color: #4b2f2b;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s;
        }
        .button:hover {
            background-color: #4b2f2b;
        }
    </style>
    <script type="text/javascript">
        function handleFormSubmit(role) {
            if (role === "用户") {
                window.location.href = "login_user.jsp";
            } else{
                window.location.href = "login_admin.jsp";
            }
        }
    </script>
</head>
<body>
<div class="container">
    <img src="picture/logo.png" alt="Logo" class="logo" width="80px">
    <div class="main-title">winning coffee</div>

    <h2>请选择登录身份</h2>
    <form id="loginForm" action="register" method="post" onsubmit="event.preventDefault(); handleFormSubmit(document.activeElement.value);">
        <input type="hidden" name="identify" id="identify" value="用户">
        <button type="submit" name="role" value="用户" class="button">用户</button>
        <button type="submit" name="role" value="管理员" class="button">管理者</button><br>
        <a href="index.jsp">退出登录</a>


    </form>
</div>
</body>
</html>

