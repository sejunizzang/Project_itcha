package com.itwill.admin;

public class Admin {
	/*
	이름             널?       유형           
	-------------- -------- ------------ 
	ADMIN_ID       NOT NULL VARCHAR2(50) 
	ADMIN_PASSWORD NOT NULL VARCHAR2(50) 
	 */
	private String adminId;
	private String adminPassword;
	
	public Admin() {
		// TODO Auto-generated constructor stub
	}
	
	@Override
	public String toString() {
		return "Admin [admin_id=" + adminId + ", admin_password=" + adminPassword + "]";
	}

	public Admin(String adminId, String admin_password) {
		super();
		this.adminId = adminId;
		this.adminPassword = admin_password;
	}

	public String getAdminId() {
		return adminId;
	}

	public void setAdminId(String adminId) {
		this.adminId = adminId;
	}

	public String getAdminPassword() {
		return adminPassword;
	}

	public void setAdminPassword(String adminPassword) {
		this.adminPassword = adminPassword;
	}
	
	
}
