package com.itwill.purchase.mapper;

import java.util.List;

import org.apache.ibatis.annotations.Insert;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

import com.itwill.purchase.Purchase;


public interface PurchaseMapper {

	// 구매 추가
	@Insert("insert into purchase (purchase_No, userinfo_Id, movie_No, movie_Price, purchase_Date) " +
			"values (purchase_purchase_no_SEQ.nextval, #{userinfoId}, #{movieNo}, #{moviePrice}, #{purchaseDate})")
	int insert(Purchase purchase) throws Exception;
	
	// 전체 구매 목록 조회
	@Select("select * from purchase")
	List<Purchase> findAllPurchases() throws Exception;
	
    // 특정 사용자 ID로 구매 목록 조회 (영화 제목도 JOIN)
    @Select("select p.purchase_no, p.userinfo_id, p.movie_no, p.movie_price, p.purchase_date, m.movie_title " +
            "from purchase p " +
            "join movie m on p.movie_no = m.movie_no " +
            "where p.userinfo_id = #{userinfoId}")
    List<Purchase> findByUserId(String userinfo_Id) throws Exception;
	
	// 특정 영화 번호로 구매 목록 조회
	@Select("select * from purchase where movie_No = #{movieNo}")
	List<Purchase> findByMovieNo(int movie_No) throws Exception;
	
	// 특정 구매 번호로 구매 조회
	@Select("select * from purchase where purchase_No = #{purchaseNo}")
	Purchase findByPurchaseNo(int purchase_No) throws Exception;
	
	// 특정 사용자 ID + 영화 번호로 구매 내역 존재 여부 확인
	@Select("select count(*) from purchase where userinfo_id = #{userinfoId} and movie_no = #{movieNo}")
	int countByUserIdandMovieNo(@Param("userinfoId") String userinfoId,@Param("movieNo") int movieNo) throws Exception;
}
