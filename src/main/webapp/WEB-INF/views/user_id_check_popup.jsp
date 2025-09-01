<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="com.itwill.userinfo.*, com.itwill.userinfo.UserInfoServiceImpl" %>
<html>
<head><title>ID 중복 확인</title></head>
<body>
<%
    String id = request.getParameter("id");
    if (id != null && !id.trim().isEmpty()) {
        UserInfoService service = new UserInfoServiceImpl();
        boolean isExist = service.isUserIdExist(id);

        if (isExist) {
%>
        <script>
            alert("❌ 이미 사용 중인 ID입니다.");
            window.close();
        </script>
<%
        } else {
%>
        <script>
            opener.document.getElementById("id").value = "<%= id %>";
            opener.document.getElementById("idChecked").value = "true";
            alert("✅ 사용 가능한 ID입니다.");
            window.close();
        </script>
<%
        }
    } else {
%>
    <form method="get">
        ID: <input type="text" name="id">
        <input type="submit" value="중복 확인">
    </form>
<%
    }
%>
</body>
</html>
