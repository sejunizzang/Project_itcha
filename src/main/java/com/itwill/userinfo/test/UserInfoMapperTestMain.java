package com.itwill.userinfo.test;

import java.io.InputStream;
import java.util.List;

import org.apache.ibatis.io.Resources;
import org.apache.ibatis.session.SqlSession;
import org.apache.ibatis.session.SqlSessionFactory;
import org.apache.ibatis.session.SqlSessionFactoryBuilder;

import com.itwill.userinfo.UserInfo;
import com.itwill.userinfo.mapper.UserInfoMapper;

public class UserInfoMapperTestMain {
    public static void main(String[] args) throws Exception {
        InputStream inputStream = Resources.getResourceAsStream("mybatis-config.xml");
        SqlSessionFactory sqlSessionFactory = new SqlSessionFactoryBuilder().build(inputStream);

        try (SqlSession sqlSession = sqlSessionFactory.openSession(true)) {
            UserInfoMapper userInfoMapper = sqlSession.getMapper(UserInfoMapper.class);

            // INSERT
            UserInfo newUser = new UserInfo();
            newUser.setUserinfoId("test123");
            newUser.setUserinfoPassword("pass123");
            newUser.setUserinfoName("임세준1");
            newUser.setUserinfoEmail("lim@test.com");
            int insertResult = userInfoMapper.insertUser(newUser);
            System.out.println("INSERT 결과: " + insertResult);

            // SELECT
            UserInfo findUser = userInfoMapper.selectUserById("test123");
            System.out.println("조회된 사용자: " + findUser.getUserinfoName());

            // UPDATE
            findUser.setUserinfoPassword("newpass");
            findUser.setUserinfoEmail("new@email.com");
            int updateResult = userInfoMapper.updateUser(findUser);
            System.out.println("UPDATE 결과: " + updateResult);

            // SELECT ALL
            List<UserInfo> userList = userInfoMapper.selectAllUsers();
            System.out.println("전체 사용자 수: " + userList.size());

            // DELETE
            int deleteResult = userInfoMapper.deleteUser("test123");
            System.out.println("DELETE 결과: " + deleteResult);
        }
    }
}
