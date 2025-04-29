package com.itwill.userinfo.mapper;

import org.apache.ibatis.annotations.*;

import com.itwill.userinfo.UserInfo;

import java.util.List;

@Mapper
public interface UserInfoMapper {

    @Insert("INSERT INTO userinfo(userinfo_id, userinfo_password, userinfo_name, userinfo_email) VALUES(#{userinfoId}, #{userinfoPassword}, #{userinfoName}, #{userinfoEmail})")
    int insertUser(UserInfo userInfo);

    @Update("UPDATE userinfo SET userinfo_password=#{userinfoPassword}, userinfo_name=#{userinfoName}, userinfo_email=#{userinfoEmail} WHERE userinfo_id=#{userinfoId}")
    int updateUser(UserInfo userInfo);

    @Delete("DELETE FROM userinfo WHERE userinfo_id=#{userinfoId}")
    int deleteUser(String userinfoId);

    @Select("SELECT userinfo_id, userinfo_password, userinfo_name, userinfo_email FROM userinfo WHERE userinfo_id=#{userinfoId}")
    UserInfo selectUserById(String userinfoId);

    @Select("SELECT userinfo_id, userinfo_password, userinfo_name, userinfo_email FROM userinfo")
    List<UserInfo> selectAllUsers();

    @Select("SELECT COUNT(*) FROM userinfo WHERE userinfo_id=#{userinfoId}")
    int countUserById(String userinfoId);
}

