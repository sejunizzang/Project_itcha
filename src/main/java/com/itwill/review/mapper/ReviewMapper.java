package com.itwill.review.mapper;

import java.util.List;

import org.apache.ibatis.annotations.Delete;
import org.apache.ibatis.annotations.Insert;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;
import org.apache.ibatis.annotations.Update;

import com.itwill.review.Review;

@Mapper
public interface ReviewMapper {
    
	// 리뷰 생성
	@Insert("insert into review (review_no, review_content, review_rating, userinfo_id, movie_no) " +
	        "values (review_review_no_SEQ.nextval, #{reviewContent}, #{reviewRating}, #{userinfoId}, #{movieNo})")
	int insertReview(Review review);

	// 리뷰 수정
	@Update("update review set review_content = #{reviewContent}, review_rating = #{reviewRating} " + "where review_no = #{reviewNo}")
	int updateReview(Review review);
	
	// 리뷰 삭제
	@Delete("delete from review where review_no = #{reviewNo}")
	int deleteReview(int reviewNo);
	
	// 리뷰 전체 조회
    @Select("select review_no, review_content, review_rating, userinfo_id, movie_no from review")
    List<Review> selectAllReviews();

    // 특정 유저가 작성한 리뷰 전체 조회
    @Select("select review_no, review_content, review_rating, userinfo_id, movie_no from review where userinfo_id = #{userinfoId}")
    List<Review> selectReviewsByUserinfoId(String userinfoId);

    // 특정 영화에 작성된 리뷰 전체 조회
    @Select("SELECT review_no, review_content, review_rating, userinfo_id, movie_no from review where movie_no = #{movieNo}")
    List<Review> selectReviewsByMovieNo(int movieNo);
    
    // 리뷰 번호로 단일 리뷰 조회
    @Select("SELECT review_no, review_content, review_rating, userinfo_id, movie_no FROM review WHERE review_no = #{reviewNo}")
    Review selectReviewByNo(int reviewNo);
    
    // 특정 유저가 특정 영화에 작성한 리뷰 여부 확인
    @Select("SELECT review_no, review_content, review_rating, userinfo_id, movie_no FROM review WHERE userinfo_id = #{userId} AND movie_no = #{movieNo}")
    Review selectReviewByUserIdAndMovieNo(@Param("userId") String userId, @Param("movieNo") int movieNo);
}