<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.itwill.review.ReviewService" %>
<%@ page import="com.itwill.review.Review" %>

<%
    request.setCharacterEncoding("UTF-8");

    String reviewNoParam = request.getParameter("reviewNo");
    String fromPage = request.getParameter("fromPage"); // 어디서 왔는지 확인

    // 삭제할 리뷰 정보 조회
    if (reviewNoParam != null) {
    	
        int reviewNo = Integer.parseInt(reviewNoParam);
        ReviewService reviewService = new ReviewService();        
        Review review = reviewService.getReviewByNo(reviewNo);
        int movieNo = review.getMovieNo();

        int result = reviewService.removeReview(reviewNo);

        if (result > 0) {
%>
            <script>
                alert('리뷰가 삭제되었습니다.');
                <% if ("review_list".equals(fromPage)) { %>
                    window.location.href = 'review_list.jsp';
                <% } else { %>
                    window.location.href = 'movie_detail.jsp?movieNo=<%= movieNo %>';
                <% } %>
            </script>
<%
        } else {
%>
            <script>
                alert('리뷰 삭제에 실패했습니다.');
                history.back();
            </script>
<%
        }
    } else {
%>
        <script>
            alert('잘못된 요청입니다.');
            history.back();
        </script>
<%
    }
%>