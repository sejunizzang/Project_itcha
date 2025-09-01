<%@page import="com.itwill.bookmark.BookmarkService"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%-- <%@include file="user_login_check.jspf" %>    --%>
<%
if (request.getMethod().equalsIgnoreCase("GET")) {
	response.sendRedirect("movie_list.jsp");
	return;
}

//장바구니에서 원하는항목을 삭제시킨후에 cart_view.jsp 로 redirection

String sUserinfoId = (String) session.getAttribute("userId");
if (sUserinfoId == null) {
	response.sendRedirect("user_login_form.jsp");
	return;
}
String movieNoStr = request.getParameter("movieNo");
BookmarkService bookmarkService = new BookmarkService();
bookmarkService.deleteBookmarkByMovieNo(sUserinfoId, Integer.parseInt(movieNoStr));
String referer = request.getHeader("referer");
response.sendRedirect(referer);
/*
response.sendRedirect("cart_view.jsp");
response.sendRedirect("cart_view_select.jsp");
response.sendRedirect("cart_view_select_update_qty.jsp");
response.sendRedirect("cart_view_select_update_qyt_all_check_delete_image.jsp");
*/
%>