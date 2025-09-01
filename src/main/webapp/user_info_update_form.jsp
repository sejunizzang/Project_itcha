<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.itwill.userinfo.UserInfo" %>
<%
    UserInfo loginUser = (UserInfo) session.getAttribute("loginUser");
    if (loginUser == null) {
        response.sendRedirect("user_login_form.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>회원정보 수정</title>
    <link rel="stylesheet" type="text/css" href="css/userupdate.css">
    <script>
        function confirmDelete() {
            if (confirm("정말 탈퇴하시겠습니까?")) {
                location.href = "user_delete_action.jsp";
            }
        }
    </script>
</head>
<body>
    <form action="user_info_update_action.jsp" method="post">
        <h2>회원정보 수정</h2>
        <table>
            <tr>
                <td>아이디</td>
                <td><input type="text" name="userinfoId" value="<%= loginUser.getUserinfoId() %>" readonly /></td>
            </tr>
            <tr>
                <td>이름</td>
                <td><input type="text" name="userinfoName" value="<%= loginUser.getUserinfoName() %>" required /></td>
            </tr>
            <tr>
                <td>이메일</td>
                <td><input type="email" name="userinfoEmail" value="<%= loginUser.getUserinfoEmail() %>" required /></td>
            </tr>
            <tr>
                <td>비밀번호</td>
                <td><input type="password" name="userinfoPassword" placeholder="변경 시에만 입력" /></td>
            </tr>
        </table>
        <input type="submit" value="정보 수정" />
        <input type="button" value="취소" onclick="location.href='itcha_main.jsp'" />
        <input type="button" value="회원 탈퇴" onclick="confirmDelete()" />
    </form>
</body>
</html>