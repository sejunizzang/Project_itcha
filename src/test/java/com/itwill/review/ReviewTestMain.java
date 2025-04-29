package com.itwill.review;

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

	}
}