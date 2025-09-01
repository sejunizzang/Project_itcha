<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.itwill.userinfo.*" %>
<%
    UserInfo loginUser = (UserInfo) session.getAttribute("loginUser");

    if (loginUser == null) {
        response.sendRedirect("user_login_form.jsp");
        return;
    }

    UserInfoService userInfoService = new UserInfoServiceImpl();
    int result = userInfoService.remove(loginUser.getUserinfoId());

    if (result == 1) {
        
        System.out.println("[회원탈퇴 완료] 사용자 ID: " + loginUser.getUserinfoId());

        session.invalidate();
        out.println("<script>alert('회원 탈퇴가 완료되었습니다.'); location.href='itcha_main.jsp';</script>");
    } else {
        out.println("<script>alert('회원 탈퇴에 실패했습니다.'); history.back();</script>");
    }
%>
