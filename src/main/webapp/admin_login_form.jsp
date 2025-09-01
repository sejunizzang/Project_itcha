<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>관리자 로그인</title>
<link rel="stylesheet" href="css/admin.css">
</head>
<body>
	<!-- ADMIN HEADER START -->
	<header class="admin-header">
	    <div class="logo">
	        <a href="admin_movie_list.jsp">
	            <img src="image/ITCHA_LOGO_main.png" alt="ITCHA 로고" class="logo-img" />
	        </a>
	    </div>
	    <div class="admin-header-right">
	        <form class="search-box" action="admin_movie_list.jsp" method="GET">
	            <input type="text" name="keyword" placeholder="영화 검색">
	            <button type="submit">검색</button>
	        </form>
            <a href="admin_add_movie_form.jsp" class="add-btn">등록</a>
	    </div>
	</header>
	<!-- ADMIN HEADER END -->
	<h2>관리자 로그인</h2>
	<form action="admin_login_action.jsp" method="POST">
		아이디 <input type="text" name="id"><br>
		비밀번호 <input type="password" name="password"><br>
		<input type="submit" value="로그인">
	</form>
</body>
</html>