<%@page import="java.util.ArrayList"%>
<%@page import="com.itwill.movie.Movie"%>
<%@page import="com.itwill.movie.MovieService"%>
<%@ page language="java" pageEncoding="UTF-8" %>
<%@ page import="com.itwill.review.Review" %>
<%@ page import="java.util.List" %>
<%@ page import="com.itwill.review.ReviewService" %>

<%
    // movieNo 파라미터 가져오기
    String movieNoStr = request.getParameter("movieNo");
    if (movieNoStr == null) {
        out.println("영화 번호가 잘못되었습니다.");
        return;
    }

    int movieNo = Integer.parseInt(movieNoStr);

    // movieService,reviewService 객체 생성
    MovieService movieService = new MovieService();
    Movie movie = movieService.searchByMovieNo(movieNo);

    ReviewService reviewService = new ReviewService();
    List<Review> reviewList = reviewService.getReviewsByMovieNo(movieNo);

    // userId 세션에서 가져오기
    String loginUserId = (String) session.getAttribute("userId");
    String formattedPrice = String.format("%,d", movie.getMoviePrice());
    
    //유저들 평점 종합 총 평점
    double averageRating = 0.0;
    if (reviewList != null && !reviewList.isEmpty()) {
        double total = 0;
        for (Review review : reviewList) {
            total += review.getReviewRating(); // 평점 누적
        }
        averageRating = total / reviewList.size(); // 평균 계산
    }
    //================영화 검색용 내용 추가======================= 
    if(movie != null && movie.getMovieTitle() !=null && !movie.getMovieTitle().trim().isEmpty()) {
    	
    	List<String> historyList = (List<String>) session.getAttribute("searchHistory");
    	if (historyList == null) {
    		historyList = new ArrayList<>();
    	}
    	
    	String currentMovieTitle = movie.getMovieTitle().trim();
    	if (historyList.contains(currentMovieTitle)) {
    		historyList.remove(currentMovieTitle);   
    }
    	historyList.add(0, currentMovieTitle);
        
        int maxHistorySize = 5;
        while(historyList.size()>maxHistorySize) {
           historyList.remove(historyList.size()-1);
        }
        session.setAttribute("searchHistory", historyList);
    }
%>

<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title><%= movie.getMovieTitle() %></title>
    <link rel="stylesheet" href="css/review.css" />
    <link rel="stylesheet" href="css/header.css" />

    <style>
        .review-preview {
            max-width: 100%;
            cursor: pointer;
        }

        .review-preview .full-text {
            display: none;
            white-space: pre-wrap;
        }

        .review-table td, .review-table th {
            padding: 10px;
            vertical-align: top;
            word-break: break-word;
        }

        .review-table .content-cell {
            max-width: 300px;
            width: 40%;
            word-break: break-word;
        }

        .review-table .fixed-cell {
            width: 10%;
            min-width: 80px;
            text-align: center;
        }
    </style>

    <script>
    const loginUserId = "<%= (loginUserId != null) ? loginUserId : "" %>";

    // 리뷰 추가 팝업 열기
    function openReviewPopup() {
        if (!loginUserId) {
        	alert("로그인이 필요합니다.");
            window.location.href = "user_login_form.jsp";
            return;
        }
        window.open(
            "review_add_action_popup_window.jsp?movieNo=<%= movieNo %>",
            "리뷰추가팝업",
            "width=700,height=450,top=150,left=300"
        );
    }

    // 리뷰 수정 팝업 열기
    function openReviewEditPopup(reviewNo) {
        window.open(
            "review_update_form_popup_window.jsp?reviewNo=" + reviewNo,
            "리뷰수정팝업",
            "width=700,height=450,top=150,left=300"
        );
    }

 	// 보고싶어요 추가 기능
    function bookmark_add_action(loginUserId, movieNo) {
        if (!loginUserId || loginUserId === "null") {
            alert("로그인이 필요합니다.");
            window.location.href = "user_login_form.jsp";
            return;
        }

        if (window.confirm('이 작품을 보고싶어요에 추가할까요?')) {
            document.bookmark_add_form.method = 'POST';
            document.bookmark_add_form.loginUserId.value = loginUserId;
            document.bookmark_add_form.movieNo.value = movieNo;
            document.bookmark_add_form.action = 'bookmark_add_action.jsp';
            document.bookmark_add_form.submit();
        }
    }

    // 리뷰 내용 더보기/접기 토글 기능
    function toggleReviewContent(element) {
        const shortText = element.querySelector('.short-text');
        const fullText = element.querySelector('.full-text');
        const toggleHint = element.querySelector('.toggle-hint');

        if (fullText.style.display === 'none') {
            fullText.style.display = 'inline';
            shortText.style.display = 'none';
            if (toggleHint) toggleHint.textContent = ' 접기';
        } else {
            fullText.style.display = 'none';
            shortText.style.display = 'inline';
            if (toggleHint) toggleHint.textContent = ' 더보기';
        }
    }
    
    // 로그인 확인하여 review_list로 연결
    function goToUserReviewList(userId) {
        if (!loginUserId) {
            alert("로그인이 필요합니다.");
            window.location.href = "user_login_form.jsp";
        } else {
            window.location.href = "review_list.jsp?userId=" + encodeURIComponent(userId);
        }
    }
    
    // 공유하기 누르면 URL 복사
    function copyPageUrl() {
        const url = window.location.href;

        navigator.clipboard.writeText(url).then(() => {
            alert("URL이 복사되었습니다!");
        }).catch(err => {
            console.error("클립보드 복사 실패:", err);
            alert("URL 복사에 실패했습니다.");
        });
    }
    </script>
</head>
<body style="background-color: black; color: white;">

    <%@ include file="include/header.jsp" %>

    <!-- 보고싶어요 추가용 히든 폼 -->
    <form name="bookmark_add_form" method="post" style="display: none;">
        <input type="hidden" name="loginUserId" />
        <input type="hidden" name="movieNo" />
    </form>

    <!-- 영화 정보 및 버튼 영역 -->
<div style="display: flex; justify-content: space-between; align-items: stretch; 
            width: 100%; max-width: 1100px; margin: 20px auto 60px auto; color: white; gap: 100px;">

    <!-- 텍스트 정보 + 버튼 그룹 포함 -->
    <div style="flex: 1; text-align: left; display: flex; flex-direction: column; justify-content: space-between;">

        <!-- 영화 정보 -->
        <div>
            <h2 style="color: white; font-size: 36px; margin-bottom: 20px;"><%= movie.getMovieTitle() %></h2>

            <div style="display: flex; flex-wrap: wrap; gap: 10px; color: #aaaaaa; font-size: 14px; margin-bottom: 15px;">
                <span style="color: white !important;"><strong>평균:</strong> <%= String.format("%.1f", averageRating) %></span>
                <span><strong>장르:</strong> <%= movie.getMovieGenre() %></span>
                <span><strong>상영 시간:</strong> <%= movie.getMovieRunningtime() %> 분</span>
            </div>

            <p style="color: #aaaaaa; font-size: 14px; margin-bottom: 10px;"><%= movie.getMovieContent() %></p>
            <p style="color: #aaaaaa; font-size: 14px; margin-bottom: 30px;"><strong>출연진:</strong> <%= movie.getMovieDetail() %></p>
        </div>

        <!-- 버튼 그룹 -->
        <div style="margin-top: auto;">
            <button onclick="location.href='purchase_form.jsp?movieNo=<%= movie.getMovieNo() %>&movieTitle=<%= movie.getMovieTitle() %>&moviePrice=<%= movie.getMoviePrice() %>'"
                    style="background: #ff2f6e; color: white; border: none; padding: 8px 12px; border-radius: 8px; 
                           font-size: 16px; font-weight: bold; margin-right: 10px;">
                구매하기
            </button>
            <button onclick="bookmark_add_action('<%=loginUserId%>', <%=movie.getMovieNo()%>)"
                    style="background: #ff2f6e; color: white; border: none; padding: 8px 12px; border-radius: 8px; 
                           font-size: 16px; font-weight: bold; margin-right: 10px;">
                보고싶어요
            </button>
            <button onclick="openReviewPopup()" 
                    style="background: #ff2f6e; color: white; border: none; padding: 8px 12px; border-radius: 8px; 
                        font-size: 16px; font-weight: bold;">
                코멘트
            </button>
            <button onclick="copyPageUrl()"
                    style="background: #333; color: white; border: none; padding: 8px 12px; border-radius: 8px; 
                           font-size: 16px; font-weight: bold; margin-left: 10px;">
                공유하기
            </button>
        </div>
    </div>

    <!-- 영화 이미지 -->
    <div style="flex-shrink: 0; width: 100%; max-width: 500px; position: relative; display: flex; align-items: stretch;">

       <!-- 그라데이션 오버레이 -->
        <div style="position: absolute; top: 0; left: 0; width: 100%; height: 100%;
                    background: linear-gradient(to right, black 0%, transparent 20%);
                    z-index: 1; pointer-events: none;"></div>

		
		
        <!-- 실제 이미지 -->
        <img src="/image/<%= movie.getMovieImg() %>" 
             alt="<%= movie.getMovieTitle() %>" 
             style="width: 100%; height: 100%; object-fit: cover; object-position: right center; display: block; position: relative; z-index: 0;">
    </div>
</div>


    <!-- 리뷰 테이블 영역 -->
    <div style="max-width: 900px; margin: 40px auto; color: white;">
        <div style="display: flex; justify-content: space-between; align-items: center; width: 100%; margin-bottom: 20px;">
            <h3 style="margin: 0; color: white; display: flex; align-items: center;">
            	잇챠 사용자 평
            <span style="margin-left: 10px; font-size: 17px; color: #ff2f6e;">
        		총 <%= (reviewList != null) ? reviewList.size() : 0 %>건
    		</span>
    		</h3>
        </div>

        <table border="1" cellpadding="10" cellspacing="0" 
               style="width: 100%; border-collapse: collapse; color: white; border-color: white; table-layout: fixed;">
            <thead style="background-color: #333;">
                <tr>
                    <!-- 테이블에서 각 열 너비 비율 지정 -->
                    <th style="color: white; width: 10%;">작성자</th>
                    <th style="color: white; width: 10%;">평점</th>
                    <th style="color: white; width: 60%;">내용</th>
                    <th style="color: white; width: 10%;">수정</th>
                    <th style="color: white; width: 10%;">삭제</th>
                </tr>
            </thead>
            <tbody>
                <% if (reviewList != null && !reviewList.isEmpty()) {
                    for (Review review : reviewList) {
                        boolean isMyReview = loginUserId != null && loginUserId.equals(review.getUserinfoId());
                %>
                    <tr>
                        <td style="text-align: center;">
    						<span onclick="goToUserReviewList('<%= review.getUserinfoId() %>')" 
          						  style="color: #ff2f6e; text-decoration: none; font-weight: bold; cursor: pointer;">
        						<%= review.getUserinfoId() %>
    						</span>
						</td>
                        <td style="text-align: center;"><%= review.getReviewRating() %> / 5</td>
                        <td style="word-wrap: break-word;">
                            <div class="review-preview" onclick="toggleReviewContent(this)">
                                <span class="short-text"><%= review.getReviewContent().length() > 50 ? review.getReviewContent().substring(0, 50) + "..." : review.getReviewContent() %></span>
                                <span class="full-text"><%= review.getReviewContent() %></span>
                                <% if (review.getReviewContent().length() > 50) { %>
                                    <span class="toggle-hint" style="color: #aaa; cursor: pointer;"> 더보기</span>
                                <% } %>
                            </div>
                        </td>

                        <% if (isMyReview) { %>
                            <td style="text-align: center;">
                                <button onclick="openReviewEditPopup(<%= review.getReviewNo() %>)"
                                        style="background: #ff2f6e; color: white; border: none; padding: 6px 10px; border-radius: 8px; 
                                               font-size: 14px; font-weight: bold;">
                                    수정
                                </button>
                            </td>
                            <td style="text-align: center;">
                                <form action="review_delete_action.jsp" method="get" onsubmit="return confirm('리뷰를 삭제하시겠습니까?');" style="margin: 0;">
                                    <input type="hidden" name="reviewNo" value="<%= review.getReviewNo() %>" />
                                    <button type="submit"
                                            style="background: #ff2f6e; color: white; border: none; padding: 6px 10px; border-radius: 8px; 
                                                   font-size: 14px; font-weight: bold;">
                                        삭제
                                    </button>
                                </form>
                            </td>
                        <% } else { %>
                            <td style="text-align: center;">-</td>
                            <td style="text-align: center;">-</td>
                        <% } %>
                    </tr>
                <% }
                } else { %>
                    <tr>
                        <td colspan="5" style="text-align: center;">아직 등록된 리뷰가 없습니다.</td>
                    </tr>
                <% } %>
            </tbody>
        </table>
    </div>
</body>
</html> 