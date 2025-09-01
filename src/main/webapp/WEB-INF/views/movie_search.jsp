<%@page import="com.itwill.movie.MovieService"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.itwill.movie.Movie"%>
<%@page import="java.util.List"%>
<%@ page contentType="text/html;charset=UTF-8" language="java"%>

<%
String searchkeyword = request.getParameter("keyword");
List<Movie> searchResults = new ArrayList<>();

boolean isSearchPerformed = (searchkeyword != null && !searchkeyword.trim().isEmpty());

List<String> historyList = (List<String>) session.getAttribute("searchHistory");

if (historyList == null) {
	historyList = new ArrayList<>();
}

if (isSearchPerformed) {
	/*
	String currentQuery = searchkeyword.trim();

	if (!currentQuery.isEmpty()) {
	if (historyList.contains(currentQuery)) {
	historyList.remove(currentQuery);
		}
	historyList.add(0, currentQuery);
	}*/
	

	MovieService movieService = new MovieService();
	searchResults = movieService.searchByMovieTitleOrGenre(searchkeyword);
}

List<Movie> recentMovies = new ArrayList<>();
if(!historyList.isEmpty()) {
	MovieService movieServiceRecent = new MovieService();
	
	for(String title : historyList) {
		
		List<Movie> foundMovies = movieServiceRecent.searchByMovieTitle(title);
		
		if(foundMovies !=null && !foundMovies.isEmpty()) {
			Movie foundMovie=foundMovies.get(0);
			recentMovies.add(foundMovie);
		}
	}
}

%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>영화 검색 입력</title>
<link rel="stylesheet" href="/css/header.css" />
<link rel="stylesheet" href="/css/search_results.css" />
</head>
<body>
	<%@ include file="/include/header.jsp"%>
	
	<%--최근검색기록확인해보기 --%>
	<h3>최근 검색한 항목</h3>
	<%
	if (recentMovies != null && !recentMovies.isEmpty()) {
	%>
	<div class="search-movie-list">
		<div class="poster-grid">
			<%
			for (Movie recentMovie : recentMovies) {
			%>
			<div class="poster-card">
				<a href="movie_detail.jsp?movieNo=<%=recentMovie.getMovieNo()%>"> <img
					src="image/<%=recentMovie.getMovieImg() != null ? recentMovie.getMovieImg() : "no-image.png"%>"
					alt="<%=recentMovie.getMovieTitle()%>" />
					<div class="overlay">
						<div class="overlay-title"><%=recentMovie.getMovieTitle()%></div>
					</div>
				</a>
			</div>
			<%
			}
			%>
		</div>
	</div>
		
	<%
	} else {
	%>
	<p>최근 검색 기록이 없습니다</p>
	<%
	}
	%>
	<hr>

	<%
	if (isSearchPerformed) {
	%>
	<%
	if (searchResults != null && !searchResults.isEmpty()) {
	%>
	<h2>
		<p class="message">
			<span class="highlight-keyword">"<%=searchkeyword%></span>" 에 대한
			검색결과
		</p>
	</h2>

	<%
	} else {
	%>
	<h2>
		<p class="message">
			<span class="highlight-keyword">"<%=searchkeyword%></span>"에 대한
			검색결과가 없습니다
		</p>
	</h2>
	</p>
	<%
	}
	%>

	<%
	} else {
	%>
	<h2>
		<p class="message">검색어를 입력해주세요!</p>
	</h2>
	<%
	}
	%>
	<div class="search-movie-list">
		<div class="poster-grid">
			<%
			for (Movie movie : searchResults) {
			%>
			<div class="poster-card">
				<a href="movie_detail.jsp?movieNo=<%=movie.getMovieNo()%>"> <img
					src="image/<%=movie.getMovieImg() != null ? movie.getMovieImg() : "no-image.png"%>"
					alt="<%=movie.getMovieTitle()%>" />
					<div class="overlay">
						<div class="overlay-title"><%=movie.getMovieTitle()%></div>
					</div>
				</a>
			</div>
			<%
			}
			%>
		</div>
	</div>

</body>
</html>