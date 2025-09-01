package com.itwill.userinfo;

public class UserInfoSQL {
    public final static String USERINFO_INSERT = "insert into userinfo(userinfo_id, userinfo_password, userinfo_name, userinfo_email, profile_image) values(?,?,?,?,?)";
    public final static String USERINFO_UPDATE = "update userinfo set userinfo_password=?, userinfo_name=?, userinfo_email=?, profile_image=? where userinfo_id=?";
    public final static String USERINFO_REMOVE = "delete from userinfo where userinfo_id=?";
    public final static String USERINFO_SELECT_BY_ID = "select userinfo_id, userinfo_password, userinfo_name, userinfo_email, profile_image from userinfo where userinfo_id=?";
    public final static String USERINFO_SELECT_ALL = "select userinfo_id, userinfo_password, userinfo_name, userinfo_email, profile_image from userinfo";
    public final static String USERINFO_SELECT_BY_ID_COUNT = "select count(*) cnt from userinfo where userinfo_id=?";
}
