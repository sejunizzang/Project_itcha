package com.itwill.userinfo.mapper;

import java.util.List;

import org.apache.ibatis.annotations.Delete;
import org.apache.ibatis.annotations.Insert;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;
import org.apache.ibatis.annotations.Update;

import com.itwill.userinfo.UserInfo;

public interface UserInfoMapper {

    @Insert("INSERT INTO userinfo(userinfo_id, userinfo_password, userinfo_name, userinfo_email, profile_image) " +
            "VALUES(#{userinfoId},#{userinfoPassword},#{userinfoName},#{userinfoEmail},#{profileImage})")
    int insertUser(UserInfo userinfo);

    @Update("UPDATE userinfo " +
            "SET userinfo_password = #{userinfoPassword}, " +
            "    userinfo_name     = #{userinfoName}, " +
            "    userinfo_email    = #{userinfoEmail}, " +
            "    profile_image     = #{profileImage} " +
            "WHERE userinfo_id = #{userinfoId}")
    int updateUser(UserInfo userinfo);

    @Delete("DELETE FROM userinfo WHERE userinfo_id = #{userinfoId}")
    int deleteUser(@Param("userinfoId") String userinfoId);

    @Select("SELECT userinfo_id, userinfo_password, userinfo_name, userinfo_email, profile_image " +
            "FROM userinfo WHERE userinfo_id = #{userinfoId}")
    UserInfo selectUserById(@Param("userinfoId") String userinfoId);

    @Select("SELECT userinfo_id, userinfo_password, userinfo_name, userinfo_email, profile_image " +
            "FROM userinfo")
    List<UserInfo> selectAllUsers();

    @Select("SELECT count(*) FROM userinfo WHERE userinfo_id = #{userinfoId}")
    int countUserById(@Param("userinfoId") String userinfoId);
}
