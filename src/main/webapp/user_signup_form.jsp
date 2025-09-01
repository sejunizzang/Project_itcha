<%@ page language="java" pageEncoding="UTF-8" %>
<html>
<head>
<meta charset="UTF-8">
<title>회원가입</title>
<link rel="stylesheet" href="css/header.css" />
<link rel="stylesheet" href="css/user.css" />
<script>
	function openIdCheckPopup() {
		const id = document.getElementById("id").value.trim();
		if (!id) {
			alert("ID를 입력하세요.");
			return;
		}
		window.open("user_id_check_popup.jsp?id=" + encodeURIComponent(id),
				"idCheck", "width=400,height=200");
	}

	function validateForm() {
		const id = document.getElementById("id").value.trim();
		const idChecked = document.getElementById("idChecked").value;
		const password = document.getElementById("password").value;
		const confirmPassword = document.getElementById("confirmPassword").value;
		const name = document.getElementById("name").value.trim();

		if (!id || !password || !confirmPassword || !name) {
			alert("ID, 비밀번호, 비밀번호 확인, 이름은 필수 입력 항목입니다.");
			return false;
		}

		if (idChecked !== "true") {
			alert("ID 중복 확인을 먼저 해주세요.");
			return false;
		}

		if (password.length < 8) {
			alert("비밀번호는 8자 이상이어야 합니다.");
			return false;
		}

		if (password !== confirmPassword) {
			alert("비밀번호가 일치하지 않습니다.");
			return false;
		}

		return true;
	}
</script>
</head>
<body>
	<%@ include file="include/header.jsp" %>
	<h2>회원가입</h2>
	<form action="user_signup_action.jsp" method="post"
		onsubmit="return validateForm();" class="signup-container">
		아이디: <input type="text" name="id" id="id" placeholder="사용할 ID 입력">
		<input type="hidden" name="idChecked" id="idChecked" value="false">
		<button type="button" onclick="openIdCheckPopup()">중복 확인</button>
		<br> <br> 비밀번호: <input type="password" name="password"
			id="password"><br> 비밀번호 확인: <input type="password"
			id="confirmPassword" name="confirmPassword"><br> <br>
		이름: <input type="text" name="name" id="name"><br> 이메일: <input
			type="text" name="email"><br> <br> <input
			type="submit" value="가입">
	</form>
</body>
</html>
