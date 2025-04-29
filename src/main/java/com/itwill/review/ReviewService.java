package com.itwill.review;

import java.util.List;

public class ReviewService {

	private ReviewDao reviewDao;

	public ReviewService() throws Exception {
		reviewDao = new ReviewDaoImplMyBatis();
	}
	
	//리뷰 생성
	public int createReview(Review review) throws Exception {
		return reviewDao.create(review);
	}
	
	//리뷰 수정
	public int updateReview(Review review) throws Exception {
		return reviewDao.update(review);
	}

	//리뷰 삭제
	public int removeReview(int review_no) throws Exception {
		return reviewDao.remove(review_no);
	}

}
