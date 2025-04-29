package com.itwill.admin;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

public class AdminTestMain {
	AdminDao adminDao;
	@BeforeEach
	void setUp() throws Exception {
		adminDao = new AdminDaoImplMyBatis();
	}
	
	@Test
	void testInsert() throws Exception {
		Admin insertAdmin = new Admin("admin2", "admin1234");
		int insertResult = adminDao.insert(insertAdmin);
		System.out.println("Admin 생성: " + insertResult);
	}
}
