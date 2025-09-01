<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.itwill.userinfo.*" %>
<%


request.setCharacterEncoding("UTF-8");

String id = request.getParameter("id");
String password = request.getParameter("password");

if(id == null || id.trim().isEmpty() || password == null || password.trim().isEmpty()) {
    out.println("<script>alert('앗챠!! ID와 비밀번호를 입력해주세요.'); history.back();</script>");
    return;
}

try {
    UserInfoService service = new UserInfoServiceImpl();
    
    if(service.authenticate(id, password)) {
        UserInfo user = service.getUserById(id);
      
        session.setAttribute("userId", user.getUserinfoId());
        session.setAttribute("userName", user.getUserinfoName());
        session.setAttribute("loginUser", user);  
   

        
        // 세션 유지 시간 설정 (1시간)
        session.setMaxInactiveInterval(60*60);
        
        response.sendRedirect("itcha_main.jsp");
    } else {
        out.println("<script>alert('앗챠!! 인증 실패'); history.back();</script>");
    }
} catch(Exception e) {
    out.println("<script>alert('앗챠!! 시스템 오류: ' + " + e.getMessage() + "); location.href='user_login_form.jsp';</script>");
}
%>