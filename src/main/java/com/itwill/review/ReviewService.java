package com.itwill.review;

import java.util.List;

public class ReviewService {

	private ReviewDao reviewDao;

	public ReviewService() throws Exception {
		reviewDao = new ReviewDaoImplMyBatis();
	}
	
	// 리뷰 생성
	public int createReview(Review review) throws Exception {
		return reviewDao.create(review);
	}
	
	// 리뷰 수정
	public int updateReview(Review review) throws Exception {
		return reviewDao.update(review);
	}

	// 리뷰 삭제
	public int removeReview(int reviewNo) throws Exception {
		return reviewDao.remove(reviewNo);
	}
	
	// 리뷰 전체 조회
    public List<Review> getAllReviews() throws Exception {
        return reviewDao.findAllReviews();
    }

    // 특정 유저의 리뷰 조회
    public List<Review> getReviewsByUserinfoId(String userinfoId) throws Exception {
        return reviewDao.findByUserinfoId(userinfoId);
    }

    // 특정 영화의 리뷰 조회
    public List<Review> getReviewsByMovieNo(int movieNo) throws Exception {
        return reviewDao.findByMovieNo(movieNo);
    }
}
