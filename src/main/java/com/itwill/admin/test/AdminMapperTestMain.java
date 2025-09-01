package com.itwill.admin.test;

import java.io.InputStream;
import java.util.Properties;

import org.apache.ibatis.io.Resources;
import org.apache.ibatis.session.SqlSession;
import org.apache.ibatis.session.SqlSessionFactory;
import org.apache.ibatis.session.SqlSessionFactoryBuilder;

import com.itwill.admin.Admin;
import com.itwill.admin.mapper.AdminMapper;

public class AdminMapperTestMain {
    
    public static void main(String[] args) throws Exception {
    	/*
		 * 0.mybatis-config-mapper-interface.xml --> InputStream
		 */
		InputStream myBatisConfigStream = 
				Resources.getResourceAsStream("mybatis-config.xml");
		/*
		 * 1. SqlSessionFactoryBuilder
		 */
		SqlSessionFactoryBuilder sqlSessionFactoryBuilder=new SqlSessionFactoryBuilder();
		/*
		 * 2. SqlSessionFactory
		 */
		SqlSessionFactory sqlSessionFactory=sqlSessionFactoryBuilder.build(myBatisConfigStream);
		/*
		 * 3. SqlSession open (Connection)
		 */
		SqlSession sqlSession = sqlSessionFactory.openSession(true);
		System.out.println("#sqlSession:"+sqlSession);
		/*
		 * autocommit true
		 */
		
		/*
         * 4. AdminMapper 가져오기
         */
        AdminMapper adminMapper = sqlSession.getMapper(AdminMapper.class);
        System.out.println("adminMapper = " + adminMapper);

        /*
         * 5. AdminMapper 사용해서 insert 실행
         */
        Admin admin = new Admin();
        admin.setAdminId("admin1");
        admin.setAdminPassword("admin1234");

        int result = adminMapper.insert(admin);
        System.out.println("삽입 결과 : " + result);
        
        /*
         * 6. AdminMapper 사용해서 findAdminById 실행
         */
        Admin findAdmin = adminMapper.findAdminById("admin1");
        if(findAdmin != null)
        	System.out.println("조회 결과: " + findAdmin.getAdminId() + ", " + findAdmin.getAdminPassword());
        else
        	System.out.println("조회 결과: 실패");
        
        /*
		 * 7. SqlSession close
		 */
		sqlSession.close();
    }
}
