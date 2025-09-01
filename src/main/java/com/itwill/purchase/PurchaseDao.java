package com.itwill.purchase;

import java.util.List;

public interface PurchaseDao {
	
	// 구매 추가
	int add(Purchase purchase) throws Exception;
	
	// 전체 구매 목록 조회
	List<Purchase> findAllPurchase() throws Exception;
	
	// 특정 사용자 ID로 구매 목록 조회
	List<Purchase> findByUserId(String userinfo_Id) throws Exception;
	
	// 특정 영화 번호로 구매 목록 조회
	List<Purchase> findByMovieNo(int movie_No) throws Exception;
	
	// 특정 구매 번호로 구매 조회
	Purchase findByPurchaseNo(int purchase_No) throws Exception;
	
	// 특정 사용자 ID + 영화 번호로 구매 내역 존재 여부 확인
	int countByUserIdAndMovieNo(String userinfoId, int movieNo)throws Exception;
}
