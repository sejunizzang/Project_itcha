<%@ page language="java" pageEncoding="UTF-8" %>
<html>
<head>
<meta charset="UTF-8">
<title>로그인</title>
<link rel="stylesheet" href="css/header.css" />
<link rel="stylesheet" href="css/user.css" />
</head>
<body>
<%@ include file="include/header.jsp" %>
<h2>로그인</h2>
<form action="user_login_action.jsp" method="post" class="login-container">
    아이디: <input type="text" name="id"><br>
    비밀번호: <input type="password" name="password"><br>
    <input type="submit" value="로그인">
</form>
</body>
</html>
