<%@page import="com.itwill.movie.Movie"%>
<%@page import="java.util.List"%>
<%@page import="com.itwill.movie.MovieService"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
	// 관리자 로그인 확인
	String adminId = (String)session.getAttribute("adminId");
	if(adminId == null){
		response.sendRedirect("admin_login_form.jsp");
		return;
	}
	
	String keyword = request.getParameter("keyword");
	MovieService movieService = new MovieService();
	List<Movie> movieList = null;
	
	if(keyword != null && !keyword.trim().isEmpty()){
		movieList = movieService.searchByMovieTitle(keyword.trim());
	} else {
		movieList = movieService.findAllMovies();
	}
%>
<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<title>관리자 페이지 | 영화 목록 관리</title>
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
	<div class="movie-list">
		<% for (Movie movie : movieList) { %>
			<div class="movie-card">
				<div class="poster-placeholder">
					 <img src="image/<%= movie.getMovieImg() != null ? movie.getMovieImg() : "image/no-image.png" %>" alt="영화이미지" />
				</div>
				 <div class="movie-in fo">
		            <h3><%= movie.getMovieTitle() %></h3>
		            <p class="desc"><%= movie.getMovieContent() %>></p>
		            <p class="detail">출연진: <%= movie.getMovieDetail() %></p>
		            <div class="movie-meta-row">
			            <p>상영시간: <%= movie.getMovieRunningtime() %></p>
			            <p>장르: <%= movie.getMovieGenre() %></p>
			            <p>가격: <%= movie.getMoviePrice() %></p>
		            </div>
		        </div>
		        <div class="movie-actions">
		            <a href="admin_update_movie_form.jsp?movieNo=<%= movie.getMovieNo() %>" class="btn edit">수정</a>
		            <a href="admin_delete_movie_action.jsp?movieNo=<%= movie.getMovieNo() %>" class="btn delete"
		               onclick="return confirm('정말 삭제할까요?');">삭제</a>
		        </div>
			</div>
		<% } %>
	</div>
</body>
</html>









