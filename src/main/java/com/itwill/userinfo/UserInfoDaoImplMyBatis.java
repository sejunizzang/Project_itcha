package com.itwill.userinfo;

import com.itwill.userinfo.mapper.UserInfoMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class UserInfoDaoImplMyBatis implements UserInfoDao {

    private final UserInfoMapper userInfoMapper;

    @Autowired
    public UserInfoDaoImplMyBatis(UserInfoMapper userInfoMapper) {
        this.userInfoMapper = userInfoMapper;
    }

    @Override
    public int insert(UserInfo userInfo) throws Exception {
        return userInfoMapper.insertUser(userInfo);
    }

    @Override
    public int update(UserInfo userInfo) throws Exception {
        return userInfoMapper.updateUser(userInfo);
    }

    @Override
    public int delete(String userinfoId) throws Exception {
        return userInfoMapper.deleteUser(userinfoId);
    }

    @Override
    public UserInfo findUserInfo(String userinfoId) throws Exception {
        return userInfoMapper.selectUserById(userinfoId);
    }

    @Override
    public List<UserInfo> findUserInfoList() throws Exception {
        return userInfoMapper.selectAllUsers();
    }

    @Override
    public int countByUserId(String userinfoId) throws Exception {
        return userInfoMapper.countUserById(userinfoId);
    }
}
