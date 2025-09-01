package com.itwill.review;

import java.util.List;

public interface ReviewDao {
	
	// 리뷰 생성
	int create(Review review) throws Exception;

	// 리뷰 수정
	int update(Review review) throws Exception;

	// 리뷰 삭제
	int remove(int reviewNo) throws Exception;
	
	// 리뷰 전체 조회
	List<Review> findAllReviews() throws Exception;

    // 특정 유저의 리뷰 조회
    List<Review> findByUserinfoId(String userinfoId) throws Exception;

    // 특정 영화의 리뷰 조회
    List<Review> findByMovieNo(int movieNo) throws Exception;
    
    // 특정 리뷰 번호로 리뷰 조회
    Review findByReviewNo(int reviewNo) throws Exception;

    // 유저가 특정 영화에 작성한 리뷰 조회
    Review findByUserIdAndMovieNo(String userId, int movieNo) throws Exception;
    
}