//test끝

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
        SqlSession sqlSession = sqlSessionFactory.openSession(true);
        UserInfoMapper userInfoMapper = sqlSession.getMapper(UserInfoMapper.class);
        int rowCount = userInfoMapper.insertUser(userInfo);
        sqlSession.close();
        return rowCount;
    }

    @Override
    public int update(UserInfo userInfo) throws Exception {
        SqlSession sqlSession = sqlSessionFactory.openSession(true);
        UserInfoMapper userInfoMapper = sqlSession.getMapper(UserInfoMapper.class);
        int rowCount = userInfoMapper.updateUser(userInfo);
        sqlSession.close();
        return rowCount;
    }

    @Override
    public int delete(String userinfoId) throws Exception {
        SqlSession sqlSession = sqlSessionFactory.openSession(true);
        UserInfoMapper userInfoMapper = sqlSession.getMapper(UserInfoMapper.class);
        int rowCount = userInfoMapper.deleteUser(userinfoId);
        sqlSession.close();
        return rowCount;
    }

    @Override
    public UserInfo findUserInfo(String userinfoId) throws Exception {
        SqlSession sqlSession = sqlSessionFactory.openSession(true);
        UserInfoMapper userInfoMapper = sqlSession.getMapper(UserInfoMapper.class);
        UserInfo userInfo = userInfoMapper.selectUserById(userinfoId);
        sqlSession.close();
        return userInfo;
    }

    @Override
    public List<UserInfo> findUserInfoList() throws Exception {
        SqlSession sqlSession = sqlSessionFactory.openSession(true);
        UserInfoMapper userInfoMapper = sqlSession.getMapper(UserInfoMapper.class);
        List<UserInfo> userList = userInfoMapper.selectAllUsers();
        sqlSession.close();
        return userList;
    }

    @Override
    public int countByUserId(String userinfoId) throws Exception {
        SqlSession sqlSession = sqlSessionFactory.openSession(true);
        UserInfoMapper userInfoMapper = sqlSession.getMapper(UserInfoMapper.class);
        int count = userInfoMapper.countUserById(userinfoId);
        sqlSession.close();
        return count;
    }
}
