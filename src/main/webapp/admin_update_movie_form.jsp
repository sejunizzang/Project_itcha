<%@page import="com.itwill.movie.Movie"%>
<%@page import="com.itwill.movie.MovieService"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
	int movieNo = Integer.parseInt(request.getParameter("movieNo"));
	MovieService movieService = new MovieService();
	Movie movie = movieService.searchByMovieNo(movieNo);
%>
<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<title>관리자 페이지 | 영화 수정</title>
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
	<form action="admin_update_movie_action.jsp" method="POST" enctype="multipart/form-data" class="movie-form">
		<input type="hidden" name="movieNo" value="<%= movie.getMovieNo() %>">
		<input type="hidden" name="existingImg" value="<%= movie.getMovieImg() %>">
		
		<div class="form-group">
			<label>제목</label>
			<input type="text" name="movieTitle" value="<%= movie.getMovieTitle() %>" required>
		</div>
		<div class="form-group">
			<label>줄거리</label>
			<input type="text" name="movieContent" value="<%= movie.getMovieContent() %>" required>
		</div>
		<div class="form-group">
			<label>출연진</label>
			<input type="text" name="movieDetail" value="<%= movie.getMovieDetail() %>" required>
		</div>
		<div class="form-group">
			<label>장르</label>
			<input type="text" name="movieGenre" value="<%= movie.getMovieGenre() %>" required>
		</div>
		<div class="form-group">
			<label>상영시간</label>
			<input type="text" name="movieRunningtime" value="<%= movie.getMovieRunningtime() %>" required> 분
		</div>
		<div class="form-group">
			<label>구매가격</label>
			<input type="text" name="moviePrice" value="<%= movie.getMoviePrice() %>" required>
		</div>
		<div class="form-group">
			<label>대표이미지</label>
			<input type="file" name="movieImg" accept="image/*">
			<p>현재 이미지: <%= movie.getMovieImg() != null ? movie.getMovieImg() : "없음" %></p>
		</div>
		<div class="form-submit">
			<input type="submit" value="등록">
		</div>
	</form>
</body>
</html>