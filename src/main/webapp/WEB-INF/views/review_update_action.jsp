<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="com.itwill.review.Review"%>
<%@page import="com.itwill.review.ReviewService"%>
<%
    request.setCharacterEncoding("UTF-8");

    // 전달된 파라미터 받기
    int reviewNo = Integer.parseInt(request.getParameter("reviewNo"));
    String userinfoId = request.getParameter("userId");
    int movieNo = Integer.parseInt(request.getParameter("movieNo"));
    double reviewRating = Double.parseDouble(request.getParameter("reviewRating"));
    String reviewContent = request.getParameter("reviewContent");

    // 리뷰 서비스 객체 생성
    ReviewService reviewService = new ReviewService();

    // reviewNo에 해당하는 리뷰를 가져오기
    Review review = reviewService.getReviewByNo(reviewNo);

    // 리뷰 정보 업데이트
    review.setReviewRating(reviewRating);
    review.setReviewContent(reviewContent);

    // 리뷰 업데이트 처리
    int updateResult = reviewService.updateReview(review);

    if (updateResult > 0) {
	%>
    <script>
        alert("리뷰가 성공적으로 수정되었습니다.");
        window.opener.location.reload(); // 부모창 새로고침
        window.close(); // 팝업 닫기
    </script>
	<%
    } else {
	%>
    <script>
        alert("리뷰 수정에 실패했습니다.");
        window.history.back();
    </script>
	<%
    }
	%>
