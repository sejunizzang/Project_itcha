package com.itwill.userinfo.mapper;



import org.apache.ibatis.annotations.Insert;
import org.apache.ibatis.annotations.Mapper;

import com.itwill.user.UserInfo;


@Mapper
public interface UserInfoMapper {

	@Insert
	("insert into userinfo(userinfo_id, userinfo_password, userinfo_name, userinfo_email) values(#{userinfoId},#{userinfoPassword},#{userinfoName},#{userinfoEmail})")
	public int insert(UserInfo userinfo);
}
