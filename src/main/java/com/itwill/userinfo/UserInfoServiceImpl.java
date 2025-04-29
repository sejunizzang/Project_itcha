package com.itwill.userinfo;

import java.util.List;

public class UserInfoServiceImpl implements UserInfoService {

    private UserInfoDao userInfoDao;

    public UserInfoServiceImpl() throws Exception {
        this.userInfoDao = new UserInfoDaoImplMyBatis();
    }

    @Override
    public int create(UserInfo userInfo) throws Exception {
        if (userInfoDao.countByUserId(userInfo.getUserinfoId()) > 0) {
            throw new Exception("이미 존재하는 아이디입니다.");
        }
        return userInfoDao.insert(userInfo);
    }

    @Override
    public int update(UserInfo userInfo) throws Exception {
        return userInfoDao.update(userInfo);
    }

    @Override
    public int remove(String userinfoId) throws Exception {
        return userInfoDao.delete(userinfoId);
    }

    @Override
    public UserInfo findUser(String userinfoId) throws Exception {
        return userInfoDao.findUserInfo(userinfoId);
    }

    @Override
    public List<UserInfo> findAll() throws Exception {
        return userInfoDao.findUserInfoList();
    }

    @Override
    public boolean isUserIdExist(String userinfoId) throws Exception {
        return userInfoDao.countByUserId(userinfoId) > 0;
    }
}
