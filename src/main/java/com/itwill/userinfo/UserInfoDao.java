package com.itwill.userinfo;

import java.util.List;

public interface UserInfoDao {
	
	// 회원가입
	int insert(UserInfo userInfo) throws Exception;

	// 정보수정
	int update(UserInfo userInfo) throws Exception;
	
	// 아이디 삭제
	int delete(String userinfoId) throws Exception;
	
	// 아이디 정보 저장후 반환
	UserInfo findUSerInfo(String userinfoId) throws Exception;
	
	// List 
	List<UserInfo> findUserInfoList() throws Exception;
	
	// 아이디 존재여부
	int countByUserId(String userinfoId) throws Exception;
	

}


