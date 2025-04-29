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
/*
		UserInfo userinfoInsert = new UserInfo();
		userinfoInsert.setUserinfoId("test12");
		userinfoInsert.setUserinfoPassword("12345");
		userinfoInsert.setUserinfoName("테스트이름1"); //
		userinfoInsert.setUserinfoEmail("test12@example.com");

		int insertResult = userinfoMapper.insertUser(userinfoInsert);
		System.out.println("결과 :" + insertResult);
		
		UserInfo userinfoUpdate = new UserInfo();
        userinfoUpdate.setUserinfoId("test11"); 
        userinfoUpdate.setUserinfoPassword("9999"); 
        userinfoUpdate.setUserinfoName("수정"); 
        userinfoUpdate.setUserinfoEmail("수정@example.com"); 

        
        int updateResult = userinfoMapper.updateUser(userinfoUpdate);
        System.out.println("수정 결과: " + updateResult);
 */	
		UserInfo userinfoDelete = new UserInfo();
		userinfoDelete.setUserinfoId("test11");
		
		int deleteResult = userinfoMapper.deleteUser("test11");
		System.out.println("삭제 결과:" + deleteResult);
		
		

		sqlSession.close();
	}
}
