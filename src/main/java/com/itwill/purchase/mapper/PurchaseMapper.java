package com.itwill.purchase.mapper;

import java.util.List;

import org.apache.ibatis.annotations.Insert;
import org.apache.ibatis.annotations.Select;

import com.itwill.purchase.Purchase;


public interface PurchaseMapper {

	// 구매 추가
	@Insert("insert into purchase (purchase_No, userinfo_Id, movie_No, movie_Price, purchase_Date) " +
            "values (#{purchase_No}, #{userinfo_Id}, #{movie_No}, #{movie_Price}, #{purchase_Date})")
	int insert(Purchase purchase) throws Exception;
	
	// 전체 구매 목록 조회
	@Select("select * from purchase")
	List<Purchase> findAllPurchases() throws Exception;
	
	// 특정 사용자 ID로 구매 목록 조회
	@Select("select * from purchase where userinfo_Id = #{userinfo_Id}")
	List<Purchase> findByUserId(String userinfo_Id) throws Exception;
	
	// 특정 영화 번호로 구매 목록 조회
	@Select("select * from purchase where movie_no = #{movie_no}")
	List<Purchase> findByMovieNo(int movie_No) throws Exception;
	
	// 특정 구매 번호로 구매 조회
	@Select("select * from purchase where purchase_No = #{purchase_No}")
	Purchase findByPurchaseNo(int purchase_No) throws Exception;
}
