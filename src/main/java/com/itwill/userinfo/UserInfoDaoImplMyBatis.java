package com.itwill.userinfo;



import java.util.List;

import org.apache.ibatis.io.Resources;
import org.apache.ibatis.session.SqlSession;
import org.apache.ibatis.session.SqlSessionFactory;
import org.apache.ibatis.session.SqlSessionFactoryBuilder;

import com.itwill.userinfo.mapper.UserInfoMapper;

public class UserInfoDaoImplMyBatis implements UserInfoDao {

    private SqlSessionFactory sqlSessionFactory;

    public UserInfoDaoImplMyBatis() throws Exception {
        this.sqlSessionFactory = new SqlSessionFactoryBuilder()
                .build(Resources.getResourceAsStream("mybatis-config.xml"));
    }

    @Override
    public int insert(UserInfo userInfo) throws Exception {
        try (SqlSession sqlSession = sqlSessionFactory.openSession(true)) {
            UserInfoMapper userInfoMapper = sqlSession.getMapper(UserInfoMapper.class);
            return userInfoMapper.insertUser(userInfo);
        }
    }

    @Override
    public int update(UserInfo userInfo) throws Exception {
        try (SqlSession sqlSession = sqlSessionFactory.openSession(true)) {
            UserInfoMapper userInfoMapper = sqlSession.getMapper(UserInfoMapper.class);
            return userInfoMapper.updateUser(userInfo);
        }
    }

    @Override
    public int delete(String userinfoId) throws Exception {
        try (SqlSession sqlSession = sqlSessionFactory.openSession(true)) {
            UserInfoMapper userInfoMapper = sqlSession.getMapper(UserInfoMapper.class);
            return userInfoMapper.deleteUser(userinfoId);
        }
    }

    @Override
    public UserInfo findUserInfo(String userinfoId) throws Exception {
        try (SqlSession sqlSession = sqlSessionFactory.openSession(true)) {
            UserInfoMapper userInfoMapper = sqlSession.getMapper(UserInfoMapper.class);
            return userInfoMapper.selectUserById(userinfoId);
        }
    }

    @Override
    public List<UserInfo> findUserInfoList() throws Exception {
        try (SqlSession sqlSession = sqlSessionFactory.openSession(true)) {
            UserInfoMapper userInfoMapper = sqlSession.getMapper(UserInfoMapper.class);
            return userInfoMapper.selectAllUsers();
        }
    }

    @Override
    public int countByUserId(String userinfoId) throws Exception {
        try (SqlSession sqlSession = sqlSessionFactory.openSession(true)) {
            UserInfoMapper userInfoMapper = sqlSession.getMapper(UserInfoMapper.class);
            return userInfoMapper.countUserById(userinfoId);
        }
    }
}
