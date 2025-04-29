package com.itwill.admin;

public class Admin {
	/*
	이름             널?       유형           
	-------------- -------- ------------ 
	ADMIN_ID       NOT NULL VARCHAR2(50) 
	ADMIN_PASSWORD NOT NULL VARCHAR2(50) 
	 */
	private String adminId;
	private String admin_password;
	
	public Admin() {
		// TODO Auto-generated constructor stub
	}
	
	@Override
	public String toString() {
		return "Admin [admin_id=" + adminId + ", admin_password=" + admin_password + "]";
	}

	public Admin(String admin_id, String admin_password) {
		super();
		this.adminId = admin_id;
		this.admin_password = admin_password;
	}

	public String getAdmin_id() {
		return adminId;
	}

	public void setAdmin_id(String admin_id) {
		this.adminId = admin_id;
	}

	public String getAdmin_password() {
		return admin_password;
	}

	public void setAdmin_password(String admin_password) {
		this.admin_password = admin_password;
	}
	
	
}
