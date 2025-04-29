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
}