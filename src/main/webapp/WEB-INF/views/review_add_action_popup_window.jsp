<%@ page import="com.itwill.movie.Movie"%>
<%@ page import="com.itwill.movie.MovieService"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>코멘트</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            padding: 20px;
        }
        form {
            width: 100%;
        }
        .form-row {
            display: flex;
            justify-content: space-between;
            gap: 10px;
            margin-bottom: 12px;
        }
        .form-row input {
            flex: 1;
            padding: 8px;
            box-sizing: border-box;
        }
        textarea {
            width: 100%;
            height: 120px;
            padding: 8px;
            box-sizing: border-box;
            margin-bottom: 12px;
        }
        input[type="submit"] {
            background-color: #ff2f6e;
            color: white;
            border: none;
            padding: 10px 16px;
            cursor: pointer;
            border-radius: 4px;
        }
    </style>
</head>
<body>
<%
    // URL 파라미터에서 movieNo 값을 받음
    int movieNo = Integer.parseInt(request.getParameter("movieNo"));
    
    // MovieService를 통해 해당 영화 정보를 가져옴
    MovieService movieService = new MovieService();
    Movie movie = movieService.searchByMovieNo(movieNo); // 영화 정보 조회
    
    String movieTitle = movie.getMovieTitle();
    
    // 세션에서 로그인된 사용자의 userinfoId를 가져옴
    String loginUserId = (String) session.getAttribute("userId"); // 로그인된 사용자 ID 가져오기
%>

<h2><%= movieTitle %><h2>

<form action="review_add_action.jsp" method="post">
    <!-- 세션에서 가져온 userinfoId와 movieNo 값을 hidden input으로 전달 -->
    <input type="hidden" name="userinfoId" value="<%= loginUserId %>" />
    <input type="hidden" name="movieNo" value="<%= movieNo %>" /> 
    
    <div class="form-row">
        <input type="number" name="reviewRating" min="1" max="5" step="0.1" placeholder="평점(1.0 ~ 5.0)" required />
    </div>

    <textarea name="reviewContent" placeholder="이 작품에 대한 생각을 자유롭게 표현해주세요." required></textarea>

    <input type="submit" value="저장">
</form>

</body>
</html>