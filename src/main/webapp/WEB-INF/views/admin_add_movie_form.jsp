<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<title>관리자 페이지 | 영화 등록</title>
	<link rel="stylesheet" href="css/admin.css">
</head>
<body>
	<header class="admin-header">
	    <div class="logo">
	        <a href="admin_movie_list.jsp">
	            <img src="image/ITCHA_LOGO_main.png" alt="ITCHA 로고" class="logo-img" />
	        </a>
	    </div>
	    <!-- <div class="admin-header-right">
	        <form class="search-box" action="admin_movie_list.jsp" method="GET">
	            <input type="text" name="keyword" placeholder="영화 검색">
	            <button type="submit">검색</button>
	            <a href="admin_add_movie_form.jsp" class="add-btn">등록</a>
	        </form>
	    </div> -->
	</header>
	<form action="admin_add_movie_action.jsp" method="POST" enctype="multipart/form-data" class="movie-form">
		<div class="form-group">
			<label>제목</label>
			<input type="text" name="movieTitle" required>
		</div>
		<div class="form-group">
			<label>줄거리</label>
			<input type="text" name="movieContent" required>
		</div>
		<div class="form-group">
			<label>출연진</label>
			<input type="text" name="movieDetail" required>
		</div>
		<div class="form-group">
			<label>장르</label>
			<input type="text" name="movieGenre" required>
		</div>
		<div class="form-group">
			<label>상영시간</label>
			<input type="text" name="movieRunningtime" required> 분
		</div>
		<div class="form-group">
			<label>구매가격</label>
			<input type="text" name="moviePrice" required>
		</div>
		<div class="form-group">
			<label>대표이미지</label>
			<input type="file" name="movieImg" accept="image/*">
		</div>
		<div class="form-submit">
			<input type="submit" value="등록">
		</div>
	</form>
</body>
</html>