package com.itwill.userinfo;

import java.util.List;

public interface UserInfoService {
    // 회원가입
    int create(UserInfo userInfo) throws Exception;

    // 정보수정
    int update(UserInfo userInfo) throws Exception;

    // 회원탈퇴
    int remove(String userinfoId) throws Exception;

    // 회원정보 조회
    UserInfo findUser(String userinfoId) throws Exception;

    // 전체회원 조회
    List<UserInfo> findAll() throws Exception;

    // 아이디 중복체크
    boolean isUserIdExist(String userinfoId) throws Exception;
    
    // 로그인 인증
    boolean authenticate(String userId, String password) throws Exception;
    
    // 아이디로 회원정보 조회
    UserInfo getUserById(String userId) throws Exception;
}