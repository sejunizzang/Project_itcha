<%@page import="java.util.List, java.util.Map, java.util.stream.Collectors"%>
<%@page import="com.itwill.movie.MovieService, com.itwill.movie.Movie"%>
<%@page import="com.itwill.userinfo.UserInfo"%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
// 1. 세션 체크 (필수)
UserInfo loginUser = (UserInfo) session.getAttribute("loginUser");
System.out.println("메인 페이지 - 세션 확인: " + (loginUser != null ? loginUser.getUserinfoId() : "null"));

// 2. 영화 데이터 로드
MovieService movieService = new MovieService();
List<Movie> movieList = movieService.movieList();

// 3. 장르별 그룹핑 (데이터 없을 경우 예외 처리)
Map<String, List<Movie>> genreMap = null;
if(movieList != null && !movieList.isEmpty()) {
    genreMap = movieList.stream()
                       .collect(Collectors.groupingBy(Movie::getMovieGenre));
} else {
    System.out.println("영화 데이터 없음");
}
%>



<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>ITCHA | 메인</title>
    <!-- 절대 경로로 변경 -->
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/header.css">
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/main.css">
    <style>
        .genre-title {
            color: white;
            font-size: 24px;
            margin: 30px 10px 10px;
        }
        /* 데이터 없을 경우 표시 */
        .no-data {
            color: white;
            text-align: center;
            padding: 50px;
            font-size: 18px;
        }
    </style>
</head>
<body>
    <%@ include file="/include/header.jsp" %>
    <!-- [추가 시작] 슬라이더 영역 -->
    <div class="slider-container">
        <%
            List<Movie> sliderMovies = movieList.subList(0, Math.min(3, movieList.size()));
            int slideIndex = 0;
            for (Movie movie : sliderMovies) {
        %>
            <div class="slider-slide <%= slideIndex == 0 ? "active" : "" %>">
                <img src="image/<%= movie.getMovieImg() != null ? movie.getMovieImg() : "no-image.png" %>" alt="<%= movie.getMovieTitle() %>">
				<div class="slider-content-wrapper">
	                <div class="slider-content">
	                    <h2><%= movie.getMovieTitle() %></h2>
	                    <p><%= movie.getMovieContent() %></p>
	                </div>
				</div>
            </div>
        <%
                slideIndex++;
            }
        %>

        <div class="slider-dots">
            <% for (int i = 0; i < sliderMovies.size(); i++) { %>
                <div class="slider-dot <%= i == 0 ? "active" : "" %>"></div>
            <% } %>
        </div>
    </div>
    <!-- ============================ -->
    <div class="user-movie-list">
        <% if(genreMap == null || genreMap.isEmpty()) { %>
            <div class="no-data">앗챠!! 현재 상영 중인 영화가 없습니다.</div>
        <% } else {
            for (String genre : genreMap.keySet()) { %>
                <h2 class="genre-title"><%= genre %></h2>
                <div class="thumbnail-grid">
                    <% for (Movie movie : genreMap.get(genre)) { %>
                        <div class="thumbnail-card">
                            <a href="movie_detail.jsp?movieNo=<%= movie.getMovieNo() %>">
                                <!-- 이미지 경로 수정 -->
                                <img src="<%= request.getContextPath() %>/image/<%= movie.getMovieImg() != null ? movie.getMovieImg() : "no-image.png" %>" 
                                     alt="<%= movie.getMovieTitle() %>">
                                <div class="overlay">
                                    <div class="overlay-title"><%= movie.getMovieTitle() %></div>
                                </div>
                            </a>
                        </div>
                    <% } %>
                </div>
            <% }
        } %>
    </div>

    <!-- 디버깅용 출력 -->
    <div style="display:none;">
        세션 ID: <%= session.getId() %><br>
        로그인 사용자: <%= loginUser != null ? loginUser.getUserinfoId() : "미로그인" %>
    </div>
    
    <!-- === [추가] 슬라이더 자바스크립트 === -->
    <script src="/js/main.js"></script>  
</body>
</html>