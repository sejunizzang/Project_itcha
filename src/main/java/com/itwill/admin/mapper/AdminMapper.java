package com.itwill.admin.mapper;

import org.apache.ibatis.annotations.Insert;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Select;

import com.itwill.admin.Admin;

@Mapper
public interface AdminMapper {
	/*
	 * Admin 계정 생성
	 */
	@Insert("insert into admin values (#{adminId}, #{adminPassword})")
	int insert(Admin admin) throws Exception;
	
	/*
	 * Admin 정보 확인
	 */
	@Select("select * from admin where admin_id = #{adminId}")
	Admin findAdminById(String adminId) throws Exception;
}
