<%@ page language="java" pageEncoding="UTF-8"%>
<%@ page import="com.itwill.movie.Movie" %>
<%@ page import="com.itwill.movie.MovieService" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<title>ITCHA | 결제 폼</title>
<link rel="stylesheet" href="/css/header.css" />

<style>
    body {
        background-color: #222; 
        font-family: 'Noto Sans KR', sans-serif;
    }

    h2 {
        color: #ff2f6e;
        text-align: center;
        margin: 50px 0;
    }

    form {
        background-color: #333;
        border-radius: 8px;
        padding: 20px;
        width: 400px;
        margin: 0 auto;
        color: white;
    }

    .form-row {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 10px;
    }

    .text-block label {
        font-size: 16px;
        font-weight: bold;
        display: block;
        margin-bottom: 5px;
    }

    .text-block span {
        font-size: 16px;
        display: block;
        margin-bottom: 5px;
    }

    .price-block {
        margin-bottom: 15px;
    }

    input[type="submit"] {
        background-color: #ff2f6e;
        color: white;
        padding: 10px 20px;
        font-size: 16px;
        font-weight: bold;
        border: none;
        border-radius: 8px;
        width: 100%;
        cursor: pointer;
    }

    input[type="submit"]:hover {
        background-color: #e52660;
    }

    .movie-poster {
        width: 192px;
        height: auto;
        margin-left: 10px;
    }
</style>
</head>
<body>
    <%@ include file="/include/header.jsp"%>
    <%
    String userinfoId = (String) session.getAttribute("userId");
    if (userinfoId == null) {
        response.sendRedirect("user_login_form.jsp");
        return;
    }

    String movieNoStr = request.getParameter("movieNo");
    String movieTitle = request.getParameter("movieTitle");
    String moviePriceStr = request.getParameter("moviePrice");

    // MovieService 객체를 사용하여 영화 정보 가져오기
    MovieService movieService = new MovieService();
    Movie movie = movieService.searchByMovieNo(Integer.parseInt(movieNoStr)); // 영화 정보 가져오기
    
    String movieImg = movie.getMovieImg();
    if (movieImg == null || movieImg.equals("")) {
        movieImg = "no-image.png"; // 기본 이미지 설정
    }
    
    session.setAttribute("movieNo", movieNoStr);
    session.setAttribute("movieTitle", movieTitle);
    session.setAttribute("moviePrice", moviePriceStr);
    session.setAttribute("movieImg", movieImg);

    if (movieNoStr == null || movieNoStr.equals("")) movieNoStr = "0";
    if (movieTitle == null || movieTitle.equals("")) movieTitle = "제목없음";
    if (moviePriceStr == null || moviePriceStr.equals("")) moviePriceStr = "0";

    int moviePrice = 0;
    try {
        moviePrice = Integer.parseInt(moviePriceStr);
    } catch(NumberFormatException e) {
        moviePrice = 0;
    }
    String formattedPrice = String.format("%,d", moviePrice);
    %>

    <h2>영화 구매</h2>

    <form action="purchase_action.jsp" method="post">
        <input type="hidden" name="userinfoId" value="<%= userinfoId %>"/>
        <input type="hidden" name="movieNo" value="<%= movieNoStr %>"/>
        <input type="hidden" name="movieTitle" value="<%= movieTitle %>"/>
        <input type="hidden" name="moviePrice" value="<%= moviePriceStr %>"/>
        <input type="hidden" name="movieImg" value="<%= movieImg %>"/>

        <div class="form-row">
            <div class="text-block">
                <label>영화 제목 :</label>
                <span><%= movieTitle %></span>
            </div>
            <!-- 영화 이미지 출력 -->
            <img class="movie-poster" src="/image/<%= movieImg %>" alt="영화 포스터">
        </div>

        <div class="price-block">
            <label>가격 :</label>
            <span><%= formattedPrice %> 원</span>
        </div>

        <input type="submit" value="결제하기"/>
    </form>
</body>
</html>
