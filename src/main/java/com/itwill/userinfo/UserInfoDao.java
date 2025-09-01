
package com.itwill.userinfo;

import java.util.List;

public interface UserInfoDao {
	
	// 회원가입
	int insert(UserInfo userInfo) throws Exception;

	// 정보수정
	int update(UserInfo userInfo) throws Exception;
	
	// 아이디 삭제
	int delete(String userinfoId) throws Exception;
	
	// 아이디 정보 조회
	UserInfo findUserInfo(String userinfoId) throws Exception;
	
	// 사용자 정보조회
	List<UserInfo> findUserInfoList() throws Exception;
	
	// 아이디 존재여부(중복체크)
	int countByUserId(String userinfoId) throws Exception;
	

}


