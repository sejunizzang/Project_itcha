package com.itwill.review.mapper;

import org.apache.ibatis.annotations.Delete;
import org.apache.ibatis.annotations.Insert;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Update;

import com.itwill.review.Review;

@Mapper
public interface ReviewMapper {
    
    @Insert("INSERT INTO review (review_no, review_content, review_rating, userinfo_id, movie_no) " +
            "VALUES (review_review_no_SEQ.nextval, #{review_content}, #{review_rating}, #{userinfo_id}, #{movie_no})")
    int insertReview(Review review);
    
    @Update("UPDATE review SET review_content = #{review_content}, review_rating = #{review_rating} " +
            "WHERE review_no = #{review_no}")
    int updateReview(Review review);
    
    @Delete("DELETE FROM review WHERE review_no = #{review_no}")
    int deleteReview(int review_no);
}