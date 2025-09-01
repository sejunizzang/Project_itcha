package com.itwill.purchase;

import java.util.List;

public class PurchaseService {

	private PurchaseDao purchaseDao;
	
	public PurchaseService() throws Exception {
		purchaseDao = new PurchaseDaoImplMyBatis();
	}
	
	// 구매 추가
	public int addPurchase(Purchase purchase) throws Exception {
		return purchaseDao.add(purchase);
	}
	
	// 전체 구매 목록 조회
	public List<Purchase> getAllPurchase() throws Exception {
		return purchaseDao.findAllPurchase();
	}
	
	// 특정 사용자 ID로 구매 목록 조회
	public List<Purchase> getPurchaseByUserId(String userinfo_Id) throws Exception {
		return purchaseDao.findByUserId(userinfo_Id);
	}
	
	// 특정 영화 번호로 구매 목록 조회
	public List<Purchase> getPurchaseByMovieNo(int movie_No) throws Exception {
		return purchaseDao.findByMovieNo(movie_No);
	}
	
	// 특정 사용자 ID로 구매 목록 조회
	public Purchase getPurchaseByPurchaseNo(int purchase_No) throws Exception {
		return purchaseDao.findByPurchaseNo(purchase_No);
	}
	
	// 특정 사용자 ID + 영화 번호로 구매 내역 존재 여부 확인
	public boolean isAlreadyPurchased(String userinfoId, int movieNo) throws Exception {
		return purchaseDao.countByUserIdAndMovieNo(userinfoId, movieNo) > 0;
	}
}
