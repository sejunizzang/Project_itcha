<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<%@page import="java.util.List"%>
<%@page import="com.itwill.review.ReviewService"%>
<%@page import="com.itwill.movie.Movie"%>
<%@page import="com.itwill.movie.MovieService"%>
<%@page import="com.itwill.review.Review"%>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>나의 코멘트</title>
    <link rel="stylesheet" href="/css/header.css" />
    <link rel="stylesheet" href="/css/review_list.css" />
    <style>
        body {
			margin: 0;
			padding: 0;
            background-color: black;
            color: white;
 			font-family: 'Noto Sans KR', sans-serif;	
        }

        table {
            width: 100%;
            border-collapse: collapse;
            table-layout: fixed;
        }

        th, td {
            padding: 10px;
            border: 1px solid white;
            text-align: center;
            word-wrap: break-word;
        }

        th {
            background-color: #333;
        }

        a {
            color: #ff2f6e;
            text-decoration: none;
        }

        a:hover {
            text-decoration: underline;
        }

        .review-preview .full-text {
            display: none;
        }

        .review-preview.expanded .short-text {
            display: none;
        }

        .review-preview.expanded .full-text {
            display: inline;
        }

        .toggle-hint {
            color: #aaa;
            cursor: pointer;
        }

        button {
            background: #ff2f6e;
            color: white;
            border: none;
            padding: 6px 10px;
            border-radius: 8px;
            font-size: 14px;
            font-weight: bold;
            cursor: pointer;
        }

        button:hover {
            background: #e0265e;
        }
    </style>

    <script>
        function toggleReviewContent(element) {
            element.classList.toggle('expanded');
        }

        function openReviewEditPopup(reviewNo) {
            window.open(
                'review_update_form_popup_window.jsp?reviewNo=' + reviewNo,
                'reviewPopup',
                'width=600,height=500,scrollbars=yes'
            );
        }
    </script>
</head>
<body>
<%@ include file="/include/header.jsp" %>

<div style="max-width: 1000px; margin: 40px auto;">
    <h2>나의 리뷰</h2>

    <%
        String suserId = (String) session.getAttribute("userId");

        if (suserId == null) {
    %>
        <p>로그인 후 사용하실 수 있습니다.</p>
    <%
            return;
        }

        ReviewService reviewService = new ReviewService();
        List<Review> reviewList = reviewService.getReviewsByUserinfoId(suserId);
    %>

    <% if (reviewList != null && !reviewList.isEmpty()) { %>
        <table>
            <thead>
                <tr>
                    <th style="width: 20%;">영화 제목</th>
                    <th style="width: 10%;">평점</th>
                    <th style="width: 50%;">리뷰 내용</th>
                    <th style="width: 10%;">수정</th>
                    <th style="width: 10%;">삭제</th>
                </tr>
            </thead>
            <tbody>
                <% for (Review review : reviewList) {
                    MovieService movieService = new MovieService();
                    Movie movie = movieService.searchByMovieNo(review.getMovieNo());
                %>
                    <tr>
                        <td><%= movie.getMovieTitle() %></td>
                        <td><%= review.getReviewRating() %> / 5</td>
                        <td>
                            <div class="review-preview" onclick="toggleReviewContent(this)">
                                <span class="short-text">
                                    <%= review.getReviewContent().length() > 50 
                                        ? review.getReviewContent().substring(0, 50) + "..." 
                                        : review.getReviewContent() %>
                                </span>
                                <span class="full-text"><%= review.getReviewContent() %></span>
                                <% if (review.getReviewContent().length() > 40) { %>
                                    <span class="toggle-hint"> 더보기</span>
                                <% } %>
                            </div>
                        </td>
                        <td style="text-align: center;">
                            <button onclick="openReviewEditPopup(<%= review.getReviewNo() %>)">수정</button>
                        </td>
                        <td style="text-align: center;">
                            <form action="review_delete_action.jsp" method="get" onsubmit="return confirm('리뷰를 삭제하시겠습니까?');" style="margin: 0;">
                                <input type="hidden" name="reviewNo" value="<%= review.getReviewNo() %>" />
                                <button type="submit">삭제</button>
                            </form>
                        </td>
                    </tr>
                <% } %>
            </tbody>
        </table>
    <% } else { %>
        <p>아직 작성한 리뷰가 없습니다.</p>
    <% } %>
</div>
</body>
</html>