package com.itwill.userinfo;

public class UserInfo {
	private String userinfoId;
	private String userinfoPassword;
	private String userinfoName;
	private String userinfoEmail;

	public UserInfo() {
	}

	public UserInfo(String userinfoId, String userinfoPassword, String userinfoName, String userinfoEmail) {
		this.userinfoId = userinfoId;
		this.userinfoPassword = userinfoPassword;
		this.userinfoName = userinfoName;
		this.userinfoEmail = userinfoEmail;
	}

	// Getter & Setter
	public String getUserinfoId() {
		return userinfoId;
	}

	public void setUserinfoId(String userinfoId) {
		this.userinfoId = userinfoId;
	}

	public String getUserinfoPassword() {
		return userinfoPassword;
	}

	public void setUserinfoPassword(String userinfoPassword) {
		this.userinfoPassword = userinfoPassword;
	}

	public String getUserinfoName() {
		return userinfoName;
	}

	public void setUserinfoName(String userinfoName) {
		this.userinfoName = userinfoName;
	}

	public String getUserinfoEmail() {
		return userinfoEmail;
	}

	public void setUserinfoEmail(String userinfoEmail) {
		this.userinfoEmail = userinfoEmail;
	}

	// toString()
	@Override
	public String toString() {
		return "UserInfo [userinfoId=" + userinfoId + ", userinfoPassword=" + userinfoPassword + ", userinfoName="
				+ userinfoName + ", userinfoEmail=" + userinfoEmail + "]";
	}
}