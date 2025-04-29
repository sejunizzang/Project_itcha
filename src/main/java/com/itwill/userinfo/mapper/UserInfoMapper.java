package com.itwill.user.mapper;

import java.util.List;
import org.apache.ibatis.annotations.*;

import com.itwill.user.UserInfo;

@Mapper
public interface UserInfoMapper {
    
    @Insert("INSERT INTO userinfo(userinfo_id, userinfo_password, userinfo_name, userinfo_email) " +
            "VALUES(#{userinfoId}, #{userinfoPassword}, #{userinfoName}, #{userinfoEmail})")
    int insertUser(UserInfo userInfo);

    @Update("UPDATE userinfo SET " +
            "userinfo_password = #{userinfoPassword}, " +
            "userinfo_name = #{userinfoName}, " +
            "userinfo_email = #{userinfoEmail} " +
            "WHERE userinfo_id = #{userinfoId}")
    int updateUser(UserInfo userInfo);

    @Delete("DELETE FROM userinfo WHERE userinfo_id = #{userinfoId}")
    int deleteUser(String userinfoId);

    @Select("SELECT userinfo_id as userinfoId, " +
            "userinfo_password as userinfoPassword, " +
            "userinfo_name as userinfoName, " +
            "userinfo_email as userinfoEmail " +
            "FROM userinfo WHERE userinfo_id = #{userinfoId}")
    UserInfo selectUserById(String userinfoId);

    @Select("SELECT userinfo_id as userinfoId, " +
            "userinfo_password as userinfoPassword, " +
            "userinfo_name as userinfoName, " +
            "userinfo_email as userinfoEmail " +
            "FROM userinfo")
    List<UserInfo> selectAllUsers();

    @Select("SELECT COUNT(*) FROM userinfo WHERE userinfo_id = #{userinfoId}")
    int countUserById(String userinfoId);
}