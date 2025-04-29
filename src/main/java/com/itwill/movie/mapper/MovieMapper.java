package com.itwill.movie.mapper;

import org.apache.ibatis.annotations.Delete;
import org.apache.ibatis.annotations.Insert;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.SelectKey;
import org.apache.ibatis.annotations.Update;

import com.itwill.movie.Movie;

@Mapper
public interface MovieMapper {
	/*
	 * Movie 등록
	 */
	@Insert("insert into movie (movie_no, movie_title, movie_content, movie_detail, movie_genre, movie_runningtime, movie_price, movie_img)"
			+ "values (#{movieNo}, #{movieTitle}, #{movieContent}, #{movieDetail}, #{movieGenre}, #{movieRunningtime}, #{moviePrice}, #{movieImg})")
	@SelectKey(
			before=true,
			resultType = java.lang.Integer.class,
			keyProperty = "movieId",
			statement = "select movie_movie_no_SEQ.nextval from dual"
			)
	int insert(Movie movie);
	
	@Update("update movie "
			+ "SET movie_title = #{movieTitle}, movie_content = #{movieContent}, movie_detail = #{movieDetail}, movie_genre = #{movieGenre}, movie_runningtime = #{movieRunningtime}, movie_price = #{moviePrice}, movie_img = #{movieImg}"
			+ "where movie_no = #{movieNo}")
	int updateMovieByNo(Movie movie);
	
	@Delete("delete from movie where movie_no = #{movieNo}")
	int deleteMovie(@Param("movieNo") Integer movieNo);
}
