package com.itwill.user;

public class userInfo {
	private String userinfo_id;
	private String userinfo_password;
	private String userinfo_name;
	private String userinfo_email;

	public userInfo(String userinfo_id, String userinfo_password, String userinfo_name, String userinfo_email) {
		super();
		this.userinfo_id = userinfo_id;
		this.userinfo_password = userinfo_password;
		this.userinfo_name = userinfo_name;
		this.userinfo_email = userinfo_email;
	}

	public String getUserinfo_id() {
		return userinfo_id;
	}

	public void setUserinfo_id(String userinfo_id) {
		this.userinfo_id = userinfo_id;
	}

	public String getUserinfo_password() {
		return userinfo_password;
	}

	public void setUserinfo_password(String userinfo_password) {
		this.userinfo_password = userinfo_password;
	}

	public String getUserinfo_name() {
		return userinfo_name;
	}

	public void setUserinfo_name(String userinfo_name) {
		this.userinfo_name = userinfo_name;
	}

	public String getUserinfo_email() {
		return userinfo_email;
	}

	public void setUserinfo_email(String userinfo_email) {
		this.userinfo_email = userinfo_email;
	}

	@Override
	public String toString() {
		return "userInfo [userinfo_id=" + userinfo_id + ", userinfo_password=" + userinfo_password + ", userinfo_name="
				+ userinfo_name + ", userinfo_email=" + userinfo_email + "]";
	}

}
