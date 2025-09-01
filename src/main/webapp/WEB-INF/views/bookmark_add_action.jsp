<%@page import="com.itwill.bookmark.BookmarkService"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%-- <%@include file="user_login_check.jspf"%>   --%>     
<%
       if(request.getMethod().equalsIgnoreCase("GET")){
       		response.sendRedirect("movie_list.jsp");
       		return;
       	}
       	/*
       	1.파라메타받기(movieNo)
       	2.보고싶어요에 영화받고 bookmark_view.jsp로redirection
       	*/
       	String sUserinfoId = (String) session.getAttribute("userId");
       	if (sUserinfoId == null) {
       	    response.sendRedirect("user_login_form.jsp");
       	    return;
       	}
       	
       	String loginUserId = request.getParameter("loginUserId");
       	String movieNoStr=request.getParameter("movieNo");
       	BookmarkService bookmarkService = new BookmarkService();
       	
       	/*
       	추가 시도 후 이미 추가됐으면 영화 상세 페이지에 남아있기
       	*/
       	int addResult = bookmarkService.addBookmark(loginUserId,Integer.parseInt(movieNoStr));
       	String addReferer = request.getHeader("referer");
       	
       	if(addResult == 0){
       		%>
       		<script>
       			alert('이미 찜한 작품입니다!');
       			location.href = '<%= addReferer %>';
       		</script>
       	<%
       	} else {
       		response.sendRedirect("bookmark_view.jsp");
       	}
       	
       	/*
       	String referer=request.getHeader("referer");
    	response.sendRedirect(referer);
    	
       	response.sendRedirect("cart_view_select.jsp");
       	response.sendRedirect("cart_view_select_update_qty.jsp");
       	response.sendRedirect("cart_view_select_update_qyt_all_check_delete_image.jsp");
       	*/
       %>