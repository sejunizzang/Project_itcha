package com.itwill.review;

import java.util.List;

public class ReviewTestMain {
	public static void main(String[] args) throws Exception {

		ReviewDao reviewDao = new ReviewDaoImplMyBatis();

		// 리뷰 생성 테스트
		Review newReview = new Review(0, "리뷰Test생성", 4.5, "sejun1", 2);
		int createResult = reviewDao.create(newReview);
		System.out.println("리뷰 생성: " + createResult);

		// 리뷰 수정 테스트(별점,내용) [나머지 column들 입력 값과 DB에 있는 값이 일치해야 수정됌]
		Review updateReview = new Review(2, "리뷰test수정", 3.5, "sejun1", 2);
		int updateResult = reviewDao.update(updateReview);
		System.out.println("리뷰 수정: " + updateResult);

		// 리뷰 삭제 테스트
		int deleteResult = reviewDao.remove(3);
		System.out.println("리뷰 삭제: " + deleteResult);

		// 전체 리뷰 조회 테스트
		List<Review> allReviews = reviewDao.findAllReviews();
		System.out.println("전체 리뷰 목록");
		for (Review review : allReviews) {
			System.out.println(review);
		}

		// 특정 유저가 작성한 리뷰 조회 테스트
		String userId = "sejun1";
		List<Review> userReviews = reviewDao.findByUserinfoId(userId);
		System.out.println(userId + " 가 작성한 리뷰 목록");
		for (Review review : userReviews) {
			System.out.println(review);
		}

		// 특정 영화에 작성된 리뷰 조회 테스트
		int movieNo = 2;
		List<Review> movieReviews = reviewDao.findByMovieNo(movieNo);
		System.out.println("영화번호 " + movieNo + " 에 대한 리뷰 목록");
		for (Review review : movieReviews) {
			System.out.println(review);

		}

	}
}