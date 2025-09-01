<%@ page contentType="text/html;charset=UTF-8"%>
<%@ page import="com.itwill.userinfo.*"%>
<%
request.setCharacterEncoding("UTF-8");

// 📌 파라미터 이름 수정: userinfoId, userinfoPassword로 받기
String id = request.getParameter("userinfoId");
String password = request.getParameter("userinfoPassword");
String name = request.getParameter("userinfoName");
String email = request.getParameter("userinfoEmail");

// 유효성 검사
if (id == null || id.trim().isEmpty() || name == null || name.trim().isEmpty() || email == null
		|| email.trim().isEmpty()) {
	out.println("<script>alert('앗챠!! 필수 항목을 모두 입력해주세요.'); history.back();</script>");
	return;
}

try {
	UserInfoService service = new UserInfoServiceImpl();
	UserInfo user = service.getUserById(id);

	if (user == null) {
		out.println("<script>alert('사용자를 찾을 수 없습니다.'); history.back();</script>");
		return;
	}

	// 비밀번호 변경을 원할 경우에만 설정
	if (password != null && !password.trim().isEmpty()) {
		user.setUserinfoPassword(password);
	}

	user.setUserinfoName(name);
	user.setUserinfoEmail(email);

	// 정보 업데이트
	service.update(user); // 올바른 메서드명

	// 세션도 갱신
	session.setAttribute("loginUser", user);
	session.setAttribute("userId", user.getUserinfoId());
	session.setAttribute("userName", user.getUserinfoName());

	out.println("<script>alert('회원 정보가 수정되었습니다.'); location.href='itcha_main.jsp';</script>");

} catch (Exception e) {
	e.printStackTrace();
	out.println("<script>alert('앗챠!! 시스템 오류: " + e.getMessage().replace("'", "")
	+ "'); location.href='user_login_form.jsp';</script>");
}
%>
