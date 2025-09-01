<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
	// 세션 무효화 (로그아웃)
	session.invalidate();
	
	// 홈이나 로그인 페이지로 리다이렉트
	response.sendRedirect("itcha_main.jsp");
%>
    