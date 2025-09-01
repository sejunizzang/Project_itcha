<%@ page import="com.itwill.userinfo.*, com.itwill.userinfo.UserInfoServiceImpl" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
request.setCharacterEncoding("UTF-8");

String id = request.getParameter("id");
String password = request.getParameter("password");
String confirmPassword = request.getParameter("confirmPassword"); // 추가
String name = request.getParameter("name");
String email = request.getParameter("email");
String idChecked = request.getParameter("idChecked"); // 추가

if (id == null || id.trim().isEmpty() ||
    password == null || password.trim().isEmpty() ||
    confirmPassword == null || confirmPassword.trim().isEmpty() ||
    name == null || name.trim().isEmpty()) {
    out.println("<script>alert('ID, 비밀번호, 비밀번호 확인, 이름은 필수 항목입니다.'); history.back();</script>");
    return;
}

if (!"true".equals(idChecked)) {
    out.println("<script>alert('ID 중복 확인을 먼저 해주세요.'); history.back();</script>");
    return;
}

if (password.length() < 8) {
    out.println("<script>alert('비밀번호는 8자 이상이어야 합니다.'); history.back();</script>");
    return;
}

if (!password.equals(confirmPassword)) {
    out.println("<script>alert('비밀번호가 일치하지 않습니다.'); history.back();</script>");
    return;
}

if (email != null && !email.isEmpty() &&
    !email.matches("^[\\w\\.-]+@[\\w\\.-]+\\.[a-zA-Z]{2,6}$")) {
    out.println("<script>alert('올바른 이메일 형식이 아닙니다.'); history.back();</script>");
    return;
}

UserInfoService service = new UserInfoServiceImpl();

try {
    if (!service.isUserIdExist(id)) {
        UserInfo user = new UserInfo();
        user.setUserinfoId(id);
        user.setUserinfoPassword(password); 
        user.setUserinfoName(name);
        user.setUserinfoEmail(email);

        int result = service.create(user);
        if (result > 0) {
            response.sendRedirect("user_login_form.jsp?joinSuccess=true");
        } else {
            out.println("<script>alert('회원가입에 실패했습니다.'); history.back();</script>");
        }
    } else {
        out.println("<script>alert('이미 사용 중인 ID입니다.'); history.back();</script>");
    }
} catch (Exception e) {
    out.println("<script>alert('오류 발생: " + e.getMessage() + "'); history.back();</script>");
}
%>