<%@ page import="com.itwill.review.Review" %>
<%@ page import="com.itwill.review.ReviewService" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    request.setCharacterEncoding("UTF-8");

    // 폼에서 파라미터를 받아오기
    String userinfoId = request.getParameter("userinfoId");
    int movieNo = Integer.parseInt(request.getParameter("movieNo"));
    String reviewContent = request.getParameter("reviewContent");
    double reviewRating = Double.parseDouble(request.getParameter("reviewRating"));

    // 사용자 ID가 세션에서 넘어오지 않은 경우 처리 (로그인 확인)
    if (userinfoId == null || userinfoId.trim().isEmpty()) {
%>
<script>
    alert("로그인 정보가 없습니다. 로그인 후 다시 시도해주세요.");
    window.history.back();
</script>
<%
        return;
    }

    try {
        // 리뷰 서비스 객체 생성
        ReviewService reviewService = new ReviewService();

        // 해당 영화에 대해 사용자가 작성한 리뷰가 있는지 체크
        boolean alreadyExists = reviewService.checkUserReview(userinfoId, movieNo);

        // 리뷰가 이미 존재하는 경우
        if (alreadyExists) {
%>
<script>
    alert("해당 영화에 대한 리뷰가 이미 존재합니다.");
    window.close();
</script>
<%
            return;
        }

        // 리뷰 객체 생성
        Review review = new Review();
        review.setUserinfoId(userinfoId);  // 리뷰 작성자 ID
        review.setMovieNo(movieNo);  // 영화 번호
        review.setReviewContent(reviewContent);  // 리뷰 내용
        review.setReviewRating(reviewRating);  // 리뷰 평점

        // 리뷰 등록 처리
        int result = reviewService.createReview(review);

        if (result > 0) {
%>
<script>
    alert("리뷰가 등록되었습니다.");
    window.opener.location.reload(); // 부모 창 새로고침
    window.close(); // 팝업 닫기
</script>
<%
        } else {
%>
<script>
    alert("리뷰 등록에 실패했습니다. 다시 시도해주세요.");
    window.history.back();
</script>
<%
        }
    } catch (Exception e) {
        e.printStackTrace();
%>
<script>
    alert("리뷰 등록 중 오류가 발생했습니다. 다시 시도해주세요.");
    window.history.back();
</script>
<%
    }
%>