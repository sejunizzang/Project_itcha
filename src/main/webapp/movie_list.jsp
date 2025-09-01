<%@page import="com.itwill.movie.MovieService"%>
<%@page import="java.util.List"%>
<%@page import="com.itwill.movie.Movie"%>

<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%
MovieService movieService = new MovieService();
List<Movie> movieList = movieService.movieList();
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>영화 목록</title>
</head>
<body>
	<h1>영화 목록</h1>
	<table>
		<thead>
			<tr>
				<th>번호</th>
				<th>제목</th>
				<th>내용</th>
				<th>출연진</th>
				<th>장르</th>
				<th>상영 시간</th>
				<th>가격</th>
				<th>영화 포스터</th>
			</tr>
		</thead>
		<tbody>
		<%
		for (Movie movie : movieList) {
		%>
			<tr>
				<td><%=movie.getMovieNo()%></td>
				<td>
					<!-- 영화 제목에 링크 추가 -->
					<a href="review_form.jsp?movieNo=<%= movie.getMovieNo() %>">
						<%= movie.getMovieTitle() %>
					</a>
				</td>
				<td><%=movie.getMovieContent()%></td>
				<td><%=movie.getMovieDetail()%></td>
				<td><%=movie.getMovieGenre()%></td>
				<td><%=movie.getMovieRunningtime()%> 분</td>
				<td><%=movie.getMoviePrice()%> 원</td>
			</tr>
		<%
		} 
		%>
		</tbody>
	</table>

</body>
</html>