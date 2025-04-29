package com.itwill.review.mapper;

import org.apache.ibatis.annotations.Delete;
import org.apache.ibatis.annotations.Insert;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Update;

import com.itwill.review.Review;

@Mapper
public interface ReviewMapper {
    
	//리뷰 생성
	@Insert("insert into review (review_no, review_content, review_rating, userinfo_id, movie_no) " +
	        "values (review_review_no_SEQ.nextval, #{review_content}, #{review_rating}, #{userinfo_id}, #{movie_no})")
	int insertReview(Review review);

	//리뷰 수정
	@Update("update review set review_content = #{review_content}, review_rating = #{review_rating} " +
	        "where review_no = #{review_no}")
	int updateReview(Review review);

	//리뷰 삭제
	@Delete("delete from review where review_no = #{review_no}")
	int deleteReview(int review_no);
}