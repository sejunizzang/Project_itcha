package com.itwill.userinfo.test;

import java.io.InputStream;
import java.util.Properties;

import org.apache.ibatis.io.Resources;
import org.apache.ibatis.session.SqlSession;
import org.apache.ibatis.session.SqlSessionFactory;
import org.apache.ibatis.session.SqlSessionFactoryBuilder;

import com.itwill.userinfo.UserInfo;
import com.itwill.userinfo.mapper.UserInfoMapper;

public class UserInfoMapperTestMain {

	public static void main(String[] args) throws Exception {

		InputStream myBatisConfigStream = Resources.getResourceAsStream("mybatis-config.xml");

		SqlSessionFactoryBuilder sqlSessionFactoryBuilder = new SqlSessionFactoryBuilder();

		SqlSessionFactory sqlSessionFactory = sqlSessionFactoryBuilder.build(myBatisConfigStream);

		SqlSession sqlSession = sqlSessionFactory.openSession(true);
		System.out.println("# SqlSession 생성: " + sqlSession);

		UserInfoMapper userinfoMapper = sqlSession.getMapper(UserInfoMapper.class);
		System.out.println("userinfoMapper =" + userinfoMapper);

		UserInfo userinfo = new UserInfo();
		userinfo.setUserinfoId("test11");
		userinfo.setUserinfoPassword("12345");
		userinfo.setUserinfoName("테스트이름1"); //
		userinfo.setUserinfoEmail("test11@example.com");

		int result = userinfoMapper.insertUser(userinfo);
		System.out.println("결과 :" + result);

		sqlSession.close();
	}
}
