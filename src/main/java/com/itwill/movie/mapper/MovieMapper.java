package com.itwill.movie.mapper;

import java.util.List;

import org.apache.ibatis.annotations.Delete;
import org.apache.ibatis.annotations.Insert;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;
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
			keyProperty = "movieNo",
			statement = "select movie_movie_no_SEQ.nextval from dual"
			)
	int insert(Movie movie);
	
	@Update("update movie "
			+ "SET movie_title = #{movieTitle}, movie_content = #{movieContent}, movie_detail = #{movieDetail}, movie_genre = #{movieGenre}, movie_runningtime = #{movieRunningtime}, movie_price = #{moviePrice}, movie_img = #{movieImg}"
			+ "where movie_no = #{movieNo}")
	int update(Movie movie);
	
	@Delete("delete from movie where movie_no = #{movieNo}")
	int delete(@Param("movieNo") Integer movieNo);

//Movie 전체 검색
	@Select("select * from movie")
	List<Movie> findAllMovies() throws Exception;
	
	//Movie no 검색(조회)
	@Select("select * from movie where movie_no = #{movieNo}")
	Movie searchByMovieNo(@Param("movieNo") int movieNo) throws Exception;
	
	//Movie title 검색(조회)
	@Select("select * from movie where movie_title like '%' || #{movieTitle} || '%'")
	List<Movie> searchByMovieTitle(@Param("movieTitle") String movieTitle) throws Exception;
	
	//Movie genre 검색(조회)
	@Select("select * from movie where movie_genre like '%' || #{movieGenre} || '%'")
	List<Movie> searchByMovieGenre(@Param("movieGenre") String movieGenre) throws Exception;
	
	//Movie title or genre 검색(조회)
	@Select("select * from movie where movie_title like '%' || #{titleOrGenre} || '%' or movie_genre like '%' || #{titleOrGenre} || '%'")
	List<Movie> searchByMovieTitleOrGenre(@Param("titleOrGenre") String searchkeyword) throws Exception;
	
	//Movie title 있는지 확인
	@Select("select count(*) from movie where movie_title = #{movieTitle}")
	int countByTitle(@Param("movieTitle") String movieTitle) throws Exception;
	
	//isSlider='Y' 영화만 조회
	@Select("SELECT * FROM movie WHERE isSlider = 'Y'")
	List<Movie> selectSliderMovies() throws Exception;
}

