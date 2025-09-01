package com.itwill.admin;

import org.apache.ibatis.io.Resources;
import org.apache.ibatis.session.SqlSession;
import org.apache.ibatis.session.SqlSessionFactory;
import org.apache.ibatis.session.SqlSessionFactoryBuilder;

import com.itwill.admin.mapper.AdminMapper;

public class AdminDaoImplMyBatis implements AdminDao {
	private SqlSessionFactory sqlSessionFactory;
	
	public AdminDaoImplMyBatis() throws Exception {
		this.sqlSessionFactory = new SqlSessionFactoryBuilder()
				.build(Resources.getResourceAsStream("mybatis-config.xml"));
	}
	
	/*
	 * 새로운 관리자 계정 생성
	 */
	@Override
	public int insert(Admin admin) throws Exception {
		SqlSession sqlSession = sqlSessionFactory.openSession(true);
		AdminMapper adminMapper = sqlSession.getMapper(AdminMapper.class);
		int insertResult = adminMapper.insert(admin);
		sqlSession.close();
		
		return insertResult;
	}
	
	/*
	 * 관리자 Id로 로그인 정보 찾기
	 */
	@Override
	public Admin findAdminById(String adminId) throws Exception {
		SqlSession sqlSession = sqlSessionFactory.openSession(true);
		AdminMapper adminMapper = sqlSession.getMapper(AdminMapper.class);
		Admin admin = adminMapper.findAdminById(adminId);
		sqlSession.close();
				
		return admin;
	}
	
}
