<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.itwill.review.ReviewService" %>
<%@ page import="com.itwill.review.Review" %>

<%@ page import="com.itwill.review.Review" %>
<%@ page import="com.itwill.review.ReviewService" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>

<%	
	// reviewNo 파라메타 받기 
    String reviewNoParam = request.getParameter("reviewNo");
    int reviewNo = Integer.parseInt(reviewNoParam);

    // 리뷰 서비스 객체 생성
    ReviewService reviewService = new ReviewService();
    
    // 리뷰 번호로 해당 리뷰를 가져옴
    Review review = reviewService.getReviewByNo(reviewNo);
%>

<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>코멘트 수정</title>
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

<h2>코멘트 수정</h2>

<form action="review_update_action.jsp" method="post">
    <input type="hidden" name="reviewNo" value="<%= review.getReviewNo() %>" />
    <input type="hidden" name="userinfoId" value="<%= review.getUserinfoId() %>" />
    <input type="hidden" name="movieNo" value="<%= review.getMovieNo() %>" />
    
    <div class="form-row">
        <input type="number" name="reviewRating" min="1" max="5" step="0.1" value="<%= review.getReviewRating() %>" required />
    </div>

    <textarea name="reviewContent" placeholder="이 작품에 대한 생각을 자유롭게 표현해주세요." required><%= review.getReviewContent() %></textarea>

    <input type="submit" value="수정 저장">
</form>

</body>
</html>