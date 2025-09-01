package com.itwill.userinfo;

public class UserInfo {
    private String userinfoId;
    private String userinfoPassword;
    private String userinfoName;
    private String userinfoEmail;
    private String profileImage;            // ★ 추가

    public UserInfo() {
    }

    // 생성자에 profileImage 포함
    public UserInfo(String userinfoId, String userinfoPassword,
                    String userinfoName, String userinfoEmail,
                    String profileImage) {
        this.userinfoId = userinfoId;
        this.userinfoPassword = userinfoPassword;
        this.userinfoName = userinfoName;
        this.userinfoEmail = userinfoEmail;
        this.profileImage = profileImage;
    }

    // 기존 생성자 유지(필요하면 사용)
    public UserInfo(String userinfoId, String userinfoPassword,
                    String userinfoName, String userinfoEmail) {
        this(userinfoId, userinfoPassword, userinfoName, userinfoEmail, null);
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

    public String getProfileImage() {      
        return profileImage;
    }

    public void setProfileImage(String profileImage) {  
        this.profileImage = profileImage;
    }

    // toString()
    @Override
    public String toString() {
        return "UserInfo [userinfoId=" + userinfoId
                + ", userinfoPassword=" + userinfoPassword
                + ", userinfoName=" + userinfoName
                + ", userinfoEmail=" + userinfoEmail
                + ", profileImage=" + profileImage   
                + "]";
    }
}
