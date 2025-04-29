package com.itwill.userinfo;

import java.util.List;

public interface UserInfoService {
	int create(UserInfo userInfo) throws Exception;

	int update(UserInfo userInfo) throws Exception;

	int remove(String userinfoId) throws Exception;

	UserInfo findUser(String userinfoId) throws Exception;

	List<UserInfo> findAll() throws Exception;

	boolean isUserIdExist(String userinfoId) throws Exception;
}
