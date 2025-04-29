package com.itwill.review;

import java.util.List;

public class ReviewService {

	private ReviewDao reviewDao;

	public ReviewService() throws Exception {
		reviewDao = new ReviewDaoImplMyBatis();
	}

	public int createReview(Review review) throws Exception {
		return reviewDao.create(review);
	}

	public int updateReview(Review review) throws Exception {
		return reviewDao.update(review);
	}

	public int removeReview(int reviewNo) throws Exception {
		return reviewDao.remove(reviewNo);
	}

}
