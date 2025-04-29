package com.itwill.purchase.test;

import java.util.Date;
import java.util.List;

import com.itwill.purchase.Purchase;
import com.itwill.purchase.PurchaseService;

public class PurchaseTestMain {

    public static void main(String[] args) throws Exception {
        PurchaseService purchaseService = new PurchaseService();
        
        // 1. 구매 생성 테스트
        Purchase newPurchase = new Purchase();
        newPurchase.setPurchaseNo(3); // auto-increment가 아니라면 수동 설정
        newPurchase.setUserinfoId("sejun2");
        newPurchase.setMovieNo(1);
        newPurchase.setMoviePrice(8000);
        newPurchase.setPurchaseDate(new Date());
        
        int insertResult = purchaseService.addPurchase(newPurchase);
        System.out.println("구매 추가 결과: " + insertResult);
        
        
        // 2. 전체 구매 목록 조회 테스트
        List<Purchase> allPurchases = purchaseService.getAllPurchase();
        System.out.println("전체 구매 목록:");
        for (Purchase p : allPurchases) {
            System.out.println(p);
        }
        
        
        // 3. 특정 사용자 ID로 조회
        List<Purchase> userPurchases = purchaseService.getPurchaseByUserId("sejun1");
        System.out.println("sejun1의 구매 목록:");
        for (Purchase p : userPurchases) {
            System.out.println(p);
        }
        
        
        // 4. 특정 영화 번호로 조회
        List<Purchase> moviePurchases = purchaseService.getPurchaseByMovieNo(1);
        System.out.println("영화 1번의 구매 목록:");
        for (Purchase p : moviePurchases) {
            System.out.println(p);
        }
		
        
        // 5. 특정 구매 번호로 조회
        Purchase purchase = purchaseService.getPurchaseByPurchaseNo(1);
        System.out.println("구매 번호 1번 조회 결과: " + purchase);
        
    }
    
}
