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
	public void testInsert() throws Exception {
		Admin insertAdmin = new Admin("admin2", "admin1234");
		int insertResult = adminDao.insert(insertAdmin);
		System.out.println("Admin 생성: " + insertResult);
	}
	
	@Test
	public void testFindAdminById() throws Exception {
		String testId = "admin2";
		Admin findAdmin = adminDao.findAdminById(testId);
		
		if (findAdmin != null) {
			System.out.println("조회 성공: " + findAdmin.getAdminId() + ", " + findAdmin.getAdminPassword());
		} else {
			System.out.println("조회 실패: 해당 ID 없음");
		}
	}
}
