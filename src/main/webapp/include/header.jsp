<%@ page language="java" contentType="text/html;charset=UTF-8"%>
<%
	String userId = (String)session.getAttribute("userId");
	String userName = (String)session.getAttribute("userName");
%>

<!-- 헤더 전체 박스 -->
<header class="header">
  <!-- 왼쪽 로고 (브라우저에 붙게) -->
  <div class="header-left">
    <a href="/itcha_main.jsp">
      <img src="/image/ITCHA_LOGO_main.png" alt="ITCHA 로고" class="logo-img" />
    </a>
  </div>

  <!-- 오른쪽 컨텐츠: 검색창, 로그인, 유저메뉴 등 -->
  <div class="header-right-wrapper">
    <div class="header-inner">
      <form class="search-box" action="/movie_search.jsp" method="get">
        <input type="text" name="keyword" placeholder="취향 분석 추천, 궁금하지 않으세요?" />
        <button type="submit">검색</button>
      </form>

      <% if (userId == null) { %>
        <a href="/user_login_form.jsp">로그인</a>
        <a href="/user_signup_form.jsp" class="join-btn">회원가입</a>
      <% } else { %>
        <a href="/bookmark_view.jsp" title="보고싶어요">
			<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
				<path fill="currentColor" fill-rule="evenodd"
					d="m18.2 4 4.77 4H23v13H1V8l4.77-4zm-.66 1.8L20.17 8H3.8l2.62-2.2zM2.8 9.8v9.4h18.4V9.8zm12.26 1.84H8.94v1.76h6.12z"
					clip-rule="evenodd" />
			</svg>
        </a>
        <a href="/purchase_list.jsp" title="구매목록">
			<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 40 40">
				<path fill="currentColor" fill-rule="evenodd"
					d="M13.2 10a7 7 0 0 1 13.6 0zm-3.07 0a10 10 0 0 1 19.73 0h6.8l1.67 23.33H1.66L3.33 10zM4.9 30.33H35.1L33.87 13H6.12zm20.1-9.5L16.67 25v-8.33z"
					clip-rule="evenodd"></path>
			</svg>
        </a>
        <a href="/review_list.jsp" title="내가 남긴 리뷰">
			<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
				<path fill="currentColor" fill-rule="evenodd"
					d="M9.06 8.62 3.2 9.4l4.41 4.43-1.04 5.97L12 17.04l5.44 2.77-1.04-5.97 4.41-4.43-5.87-.8-.87-1.43L12 2.98l-2.07 4.2zM13.03 1l2.62 5.32.38.63 6.33.85.64 1.97-4.67 4.68 1.1 6.34L17.76 22 12 19.06 6.24 22l-1.67-1.21 1.1-6.34L1 9.77l.64-1.97 6.33-.85.38-.63L10.97 1z"
					clip-rule="evenodd" />
			</svg>
        </a>
        <span class="user-greeting">
          <a href="/user_info_update_form.jsp">
            <strong><%= userName %></strong>님, 안녕하세요!
          </a>
        </span>
        <a href="/user_logout.jsp">로그아웃</a>
      <% } %>
    </div>
  </div>
</header>
