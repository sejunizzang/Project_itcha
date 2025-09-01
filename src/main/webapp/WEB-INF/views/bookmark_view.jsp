<%@page import="com.itwill.bookmark.Bookmark"%>
<%@page import="com.itwill.bookmark.BookmarkService"%>
<%@page import="java.util.List"%>
<%@page import="java.text.DecimalFormat"%>
<%@page import="java.util.ArrayList"%>
<%@ page language="java" pageEncoding="UTF-8"%>
<%-- <%@include file="user_login_check.jspf" %> --%>

<%
String sUserinfoId = (String) session.getAttribute("userId");
if (sUserinfoId == null) {
    response.sendRedirect("user_login_form.jsp");
    return;
}

BookmarkService bookmarkService = new BookmarkService();
List<Bookmark> bookmarkList = bookmarkService.getBookmarkByUserId(sUserinfoId);
%>
<!DOCTYPE html>
<html lang="ko">
<head>
<link rel="stylesheet" href="css/review.css" />
<link rel="stylesheet" href="css/header.css" />
<title>ITCHA | 보고싶어요</title>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<style>
	body {
		margin: 0;
		padding: 0;
		font-family: 'Noto Sans KR', sans-serif;
        background-color: #121212;
        color: #f0f0f0;
    }

    h2 {
        color: #ff2f6e;
        text-align: center;
        margin: 50px 0;
    }

    h3 {
        color: #ffffff;
    }

    a {
        color: #ff80a6;
        text-decoration: none;
    }

    a:hover {
        color: #ffb6c1;
    }

    .bookmark-card {
        background-color: #1e1e1e;
        border: 1px solid #333;
        border-radius: 12px;
        box-shadow: 0 2px 10px rgba(0, 0, 0, 0.3);
        padding: 20px;
        display: flex;
        justify-content: space-between;
        align-items: center;
    }

    .bookmark-card h3 a {
        color: #ffffff;
    }

    .bookmark-card p {
        margin: 0;
        font-size: 14px;
        color: #aaaaaa;
        line-height: 1.4;
    }

    .bookmark-button {
        background: #ff2f6e;
        color: white;
        border: none;
        padding: 8px 14px;
        border-radius: 6px;
        cursor: pointer;
    }

    .bookmark-button:hover {
        background: #ff457e;
    }

    .bookmark-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
    }
</style>

<script type="text/javascript">
	/*
	보고싶어요 목록 전체 삭제 [anchor 클릭시 cart 전체삭제요청 서버로전송]
	 */
	function bookmark_delete_action(sUserinfoId) {
		if(window.confirm('모든 작품을 보고싶어요에서 지울까요?')){
			document.bookmark_delete_form.method = 'POST';
			document.bookmark_delete_form.sUserinfoId.value = sUserinfoId;
			document.bookmark_delete_form.action = 'bookmark_delete_action.jsp';
			document.bookmark_delete_form.submit();
		}
	}

	/*
	보고싶어요 영화 1개 삭제 [anchor 클릭시 메세지출력후 서버로 삭제요청 하기]
	 */
	function bookmark_delete_movie_action(sUserinfoId, movieNo) {
		if (window.confirm('이 작품을 보고싶어요에서 지울까요?')) {
			document.bookmark_delete_movie_form.method = 'POST';
			document.bookmark_delete_movie_form.sUserinfoId.value = sUserinfoId;
			document.bookmark_delete_movie_form.movieNo.value = movieNo;
			document.bookmark_delete_movie_form.action = 'bookmark_delete_movie_action.jsp';
			document.bookmark_delete_movie_form.submit();
		}
	}
</script>
</head>
<body>

	<form name="bookmark_delete_form">
		<input type="hidden" name="sUserinfoId" />
	</form>

	<form name="bookmark_delete_movie_form">
		<input type="hidden" name="sUserinfoId" /> <input type="hidden"
			name="movieNo" />
	</form>

	<!-- header.jsp 인클루드 -->
	<%@ include file="include/header.jsp"%>
	<div style="text-align: center; max-width: 600px; margin: 0 auto;">
		<h2>보고싶어요</h2>
	</div>
	<div style="max-width: 800px; margin: 40px auto;">
		<div class="bookmark-header">
			<%
			if (bookmarkList != null && !bookmarkList.isEmpty()) {
			%>
			<div class="bookmark-header">
				<h3>
					찜한 영화가
					<%=bookmarkList.size()%>개 있네요!
				</h3>
				&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
				<button onclick="bookmark_delete_action('<%=sUserinfoId%>')" class="bookmark-button">
					전체 삭제
				</button>
			</div>
			<%
			} else {
			%>
			<div style="text-align: center;">
				<h3>찜한 영화가 없어요.</h3>
			</div>
			<%
			}
			%>
		</div>

		<div style="max-width: 800px; margin: 40px auto;">
		<% if (bookmarkList != null && !bookmarkList.isEmpty()) { %>
		<div style="display: flex; flex-direction: column; gap: 20px;">
			<% for (Bookmark bookmark : bookmarkList) { %>
				<div class="bookmark-card">
					<div style="flex: 1;">
						<h3 style="margin: 0 0 10px;">
							<a href="movie_detail.jsp?movieNo=<%=bookmark.getMovie().getMovieNo()%>"
	   						style="text-decoration: none; color: inherit; font-size: 20px; font-weight: bold;">
								<%= bookmark.getMovie().getMovieTitle() %>
							</a>
								<span style="font-size: 14px; color: #aaa; margin-left: 10px;">
									<%= bookmark.getMovie().getMovieGenre() %> | 
									<%= bookmark.getMovie().getMovieRunningtime() %>분
								</span>
						</h3>
						<p>
							<%= bookmark.getMovie().getMovieContent() %>
						</p>
					</div>
					<div style="margin-left: 20px;">
						<button
							onclick="bookmark_delete_movie_action('<%=sUserinfoId%>', <%=bookmark.getMovie().getMovieNo()%>)"
							class="bookmark-button">
							삭제
						</button>
					</div>
				</div>
			<% } %>
		</div>
	<% } else { %>
		<div style="text-align:center; margin-top: 40px;">
			<h3>찜한 영화가 없어요.</h3>
		</div>
	<% } %>
</div>

	</div>

</body>
</html>