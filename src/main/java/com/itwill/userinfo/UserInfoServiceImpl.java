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
        // 비밀번호 암호화 (실제 구현시)
        // userInfo.setUserinfoPassword(encryptPassword(userInfo.getUserinfoPassword()));
        return userInfoDao.insert(userInfo); // 프로필 이미지 포함하여 삽입
    }

    @Override
    public int update(UserInfo userInfo) throws Exception {
        // 프로필 이미지 포함하여 정보 수정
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

    @Override
    public boolean authenticate(String userId, String password) throws Exception {
        UserInfo user = userInfoDao.findUserInfo(userId);
        if (user == null) {
            return false;
        }
        // 암호화된 비밀번호 비교 (실제 구현시)
        // return checkPassword(password, user.getUserinfoPassword());
        return user.getUserinfoPassword().equals(password);
    }

    @Override
    public UserInfo getUserById(String userId) throws Exception {
        return userInfoDao.findUserInfo(userId);
    }

  
}
