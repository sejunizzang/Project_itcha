<%@page import="com.itwill.bookmark.BookmarkService"%>
<%@ page import="com.itwill.purchase.PurchaseService"%>
<%@ page import="com.itwill.purchase.Purchase"%>
<%@ page import="java.util.Date"%>
<%@ page import="java.text.SimpleDateFormat"%>
<%@ page import="java.text.NumberFormat"%>
<%@ page import="java.sql.SQLIntegrityConstraintViolationException"%>
<%@ page language="java" pageEncoding="UTF-8"%>

<%
request.setCharacterEncoding("UTF-8");

//파라미터 수집
String userinfoId = request.getParameter("userinfoId");
String movieNoStr = request.getParameter("movieNo");
String movieTitle = request.getParameter("movieTitle");
String moviePriceStr = request.getParameter("moviePrice");

String message = "";
int result = 0;

//파라미터 유효성 검사
if (userinfoId == null || userinfoId.trim().isEmpty() ||
	movieNoStr == null || movieNoStr.trim().isEmpty() || 
	movieTitle == null || movieTitle.trim().isEmpty() ||
	moviePriceStr == null || moviePriceStr.trim().isEmpty()) {

	message = "필수 파라미터가 누락되었습니다. 다시 시도해주세요.";
} else {
	try {
		int movieNo = Integer.parseInt(movieNoStr);
		int moviePrice = Integer.parseInt(moviePriceStr);
		
		PurchaseService purchaseService = new PurchaseService();
		
		// 구매 객체 생성
		if (purchaseService.isAlreadyPurchased(userinfoId, movieNo)) {
			message = "이미 구매한 영화입니다. 다시 확인해주세요.";
		} else {
			Purchase purchase = new Purchase();
			purchase.setUserinfoId(userinfoId);
			purchase.setMovieNo(movieNo);
			purchase.setMoviePrice(moviePrice);
			purchase.setPurchaseDate(new Date());
	
			// 구매 추가
			result = purchaseService.addPurchase(purchase);
	
			if (result > 0) {

				BookmarkService bookmarkService = new BookmarkService();
			    bookmarkService.deleteBookmarkByMovieNo(userinfoId, movieNo);
				

				message = "결제가 성공적으로 완료되었습니다!";
			} else {
				message = "결제 처리 중 오류가 발생했습니다. 다시 시도해주세요.";
			}
		}
	} catch (NumberFormatException e) {
		message = "영화 번호나 가격이 올바르지 않습니다. 다시 확인해주세요.";
	} catch (SQLIntegrityConstraintViolationException e) {
		message = "결제 실패: 입력한 사용자ID 또는 영화번호가 존재하지 않습니다.";
	} catch (Exception e) {
		message = "예상치 못한 오류가 발생했습니다. 관리자에게 문의하세요.";
		e.printStackTrace();
	}
}
// 구매날짜 포맷팅
SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
String formattedDate = sdf.format(new Date());

//천단위 콤마 포맷
String formattedPrice = "";
try {
	NumberFormat nf = NumberFormat.getInstance();
	formattedPrice = nf.format(Integer.parseInt(moviePriceStr));
} catch (NumberFormatException e) {
	formattedPrice = moviePriceStr;
}
%>

<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<title>ITCHA | 결제 결과</title>
<link rel="stylesheet" href="/css/header.css" />
<style>
body {
	font-family: 'Noto Sans KR', sans-serif;
	background-color: #222;
	color: white;
	margin: 0;
	padding: 0;
}

h2 {
	text-align: center;
	margin: 30px 0;
	font-size: 24px;
	color: #ff2f6e;
}

table {
	width: 80%;
	margin: 20px auto;
	border-collapse: collapse;
	background-color: #333;
	border-radius: 10px;
	border: 1px solid white;
}

th, td {
	padding: 12px;
	text-align: center;
	border: 1px solid white;
}

th {
	background-color: #444;
	font-weight: bold;
	color: #fff;
}

td {
	color: #fff;
}

button {
	background-color: #ff2f6e;
	color: white;
	padding: 10px 20px;
	font-size: 16px;
	font-weight: bold;
	border: none;
	border-radius: 8px;
	margin: 10px;
	cursor: pointer;
	transition: background-color 0.3s ease;
}

button:hover {
	background-color: #e52660;
}

.message-box {
	text-align: center;
	font-size: 18px;
	margin: 20px;
	background-color: #444;
	padding: 20px;
	border-radius: 10px;
	width: 80%;
	margin: 30px auto;
}

.message-box h3 {
	margin-top: 20px;
}
</style>
</head>
<body>
	<%@ include file="/include/header.jsp"%>

	<div class="message-box">
		<h2><%=message%></h2>

		<%
		if (result > 0) {
		%>
		<h3>구매 내역</h3>
		<table>
			<tr>
				<th>영화 제목</th>
				<td><%=movieTitle%></td>
			</tr>
			<tr>
				<th>가격</th>
				<td><%=formattedPrice%> 원</td>
			</tr>
			<tr>
				<th>구매 날짜</th>
				<td><%=formattedDate%></td>
			</tr>
		</table>
		<%
		}
		%>

		<div style="text-align: center;">
			<a href="itcha_main.jsp">
				<button>홈으로</button>
			</a> <a href="purchase_list.jsp">
				<button>구매 목록 보기</button>
			</a>
		</div>
	</div>
</body>
</html>