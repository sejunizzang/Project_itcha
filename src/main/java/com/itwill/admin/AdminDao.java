package com.itwill.admin;

public interface AdminDao {
	
	int insert(Admin admin) throws Exception;
	Admin findAdminById(String adminId) throws Exception;
}
