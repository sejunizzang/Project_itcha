<%@page import="com.itwill.bookmark.BookmarkService"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%-- <%@include file="user_login_check.jspf" %>  --%>
<%
if (request.getMethod().equalsIgnoreCase("GET")) {
	response.sendRedirect("movie_list.jsp");
	return;
}

String sUserinfoId = (String) session.getAttribute("userId");
if (sUserinfoId == null) {
	response.sendRedirect("user_login_form.jsp");
	return;
}

BookmarkService bookmarkService = new BookmarkService();
bookmarkService.deleteBookmarkByUserId(sUserinfoId);
String referer = request.getHeader("referer");
response.sendRedirect(referer);

/*
response.sendRedirect("cart_view.jsp");
response.sendRedirect("cart_view_select_update_qty.jsp");
*/
%>