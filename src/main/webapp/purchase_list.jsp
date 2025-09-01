<%@ page import="com.itwill.purchase.PurchaseService"%>
<%@ page language="java" pageEncoding="UTF-8"%>
<%@ page import="com.itwill.purchase.Purchase"%>
<%@ page import="java.util.List"%>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.text.NumberFormat" %>

<%
String sUserinfoId = (String) session.getAttribute("userId");
if (sUserinfoId == null) {
    out.println("사용자가 로그인되지 않았습니다.");
    return;
}

PurchaseService purchaseService = new PurchaseService();
List<Purchase> purchaseList = purchaseService.getPurchaseByUserId(sUserinfoId);

SimpleDateFormat sdf = new SimpleDateFormat("yyyy/MM/dd HH:mm:ss");
NumberFormat nf = NumberFormat.getInstance();
%>

<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<title>ITCHA | 나의 구매 목록</title>
<link rel="stylesheet" href="/css/header.css" />
<style>
    body {
		margin: 0;
		padding: 0;
        background-color: #222;
        color: white;
        font-family: 'Noto Sans KR', sans-serif;
    }

    h2 {
        color: #ff2f6e;
        text-align: center;
        margin: 50px 0;
    }

    .purchase-table {
        width: 80%;
        margin: 0 auto;
        border-collapse: collapse;
    }

    .purchase-table th, .purchase-table td {
        padding: 10px;
        text-align: center;
        border: 1px solid #ccc;
    }

    .purchase-table th {
        background-color: #333;
    }

    .purchase-table tbody tr:hover {
        background-color: #444;
    }

    .no-purchase {
        margin-top: 20px;
        font-weight: bold;
        color: #ff2f6e;
    }

    .purchase-summary {
        width: 80%;
        margin: 30px auto;
        text-align: left; /* 왼쪽 정렬 */
    }

    .purchase-summary div {
        flex: 1;
        text-align: left;
    }
</style>
</head>
<body>

<%@ include file="/include/header.jsp" %>

<h2>나의 구매 목록</h2>

<% if (purchaseList != null && !purchaseList.isEmpty()) { %>
    <div class="purchase-summary">
        <div>
            <h3>총 <%= purchaseList.size() %>개의 구매가 있습니다.</h3>
        </div>
    </div>

    <table class="purchase-table">
        <thead>
            <tr>
                <th>영화명</th>
                <th>구매 가격</th>
                <th>구매 일자</th>
            </tr>
        </thead>
        <tbody>
            <% for (Purchase purchase : purchaseList) { %>
                <tr>
                    <td><%= purchase.getMovieTitle() %></td>
                    <td><%= nf.format(purchase.getMoviePrice()) %>원</td>
                    <td><%= sdf.format(purchase.getPurchaseDate()) %></td>
                </tr>
            <% } %>
        </tbody>
    </table>

<% } else { %>
    <div class="no-purchase">
        <h3>구매한 영화가 없습니다.</h3>
    </div>
<% } %>

</body>
</html>
