package com.itwill.review;

import java.util.List;

public interface ReviewDao {
	
	//리뷰 생성
	int create(Review review) throws Exception;

	//리뷰 수정
	int update(Review review) throws Exception;

	//리뷰 삭제
	int remove(int review_no) throws Exception;
}