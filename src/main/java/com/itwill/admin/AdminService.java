package com.itwill.admin;

public class AdminService {
	
	private AdminDao adminDao;
	
	public AdminService() throws Exception {
		this.adminDao = new AdminDaoImplMyBatis();
	}
	
	/*
	 * 관리자 등록
	 */
	public int createAdmin(Admin admin) throws Exception {
		return adminDao.insert(admin);
	}
	
	/*
	 * 관리자 로그인
	 */
	public Admin login(String adminId, String adminPassword) throws Exception {
		Admin admin = adminDao.findAdminById(adminId);
		
		if(admin != null && admin.getAdminPassword().equals(adminPassword)) {
			return admin;
		}
		
		return null;
	}
}
