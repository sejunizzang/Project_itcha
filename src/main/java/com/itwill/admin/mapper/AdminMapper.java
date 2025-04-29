package com.itwill.admin.mapper;

import org.apache.ibatis.annotations.Insert;
import org.apache.ibatis.annotations.Mapper;
import com.itwill.admin.Admin;

@Mapper
public interface AdminMapper {
	/*
	 * Admin 계정 생성
	 */
	@Insert("insert into admin values (#{adminId}, #{adminPassword})")
	int insert(Admin admin) throws Exception;
}
