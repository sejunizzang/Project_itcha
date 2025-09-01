<%@page import="com.itwill.admin.Admin"%>
<%@page import="com.itwill.admin.AdminService"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
	if(request.getMethod().equalsIgnoreCase("GET")){
		response.sendRedirect("user_write_form.jsp");
		return;
	}

	response.setContentType("text/html; charset=UTF-8");
	request.setCharacterEncoding("UTF-8");
	
	String id = request.getParameter("id");
	String password = request.getParameter("password");
	
	if(id == null || id.trim().isEmpty() ||
	password == null || password.trim().isEmpty()){
		out.println("<script>alert('앗챠!! ID와 비밀번호를 입력 해주세요.'); history.back();</script>");
		return;
	}
	
	AdminService adminService = new AdminService();
	
	try{
		Admin admin = adminService.login(id, password);
		
		if(admin != null){
			session.setAttribute("adminId", admin.getAdminId());
			response.sendRedirect("admin_movie_list.jsp");
		} else {
			out.println("<script>alert('아이디 또는 비밀번호가 틀렸습니다.'); history.back();</script>");
		} 
	}catch(Exception e) {
		e.printStackTrace();
		out.println("<script>alert('로그인 중 오류가 발생했습니다.'); history.back();</script>");	
	}
%>