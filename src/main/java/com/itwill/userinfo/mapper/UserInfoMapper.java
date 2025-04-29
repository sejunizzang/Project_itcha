package com.itwill.userinfo.mapper;


import java.util.List;

import org.apache.ibatis.annotations.Delete;
import org.apache.ibatis.annotations.Insert;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;
import org.apache.ibatis.annotations.Update;

import com.itwill.userinfo.UserInfo;

public interface UserInfoMapper {

    @Insert("insert into userinfo(userinfo_id, userinfo_password, userinfo_name, userinfo_email) values(#{userinfoId},#{userinfoPassword},#{userinfoName},#{userinfoEmail})")
    int insertUser(UserInfo userinfo);

    @Update("update userinfo set userinfo_password=#{userinfoPassword}, userinfo_name=#{userinfoName}, userinfo_email=#{userinfoEmail} where userinfo_id=#{userinfoId}")
    int updateUser(UserInfo userinfo);

    @Delete("delete from userinfo where userinfo_id=#{userinfoId}")
    int deleteUser(@Param("userinfoId") String userinfoId);

    @Select("select userinfo_id, userinfo_password, userinfo_name, userinfo_email from userinfo where userinfo_id=#{userinfoId}")
    UserInfo selectUserById(@Param("userinfoId") String userinfoId);

    @Select("select userinfo_id, userinfo_password, userinfo_name, userinfo_email from userinfo")
    List<UserInfo> selectAllUsers();

    @Select("select count(*) from userinfo where userinfo_id=#{userinfoId}")
    int countUserById(@Param("userinfoId") String userinfoId);
}
