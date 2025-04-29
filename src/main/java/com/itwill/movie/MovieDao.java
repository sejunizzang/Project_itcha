package com.itwill.movie;

import java.util.List;

public interface MovieDao {

	// movie insert(추가)
	int insert(Movie movie) throws Exception;

	// 영화 전체 목록 보기
	List<Movie> findAllMovies() throws Exception;

	// movie update(수정)
	int update(Movie movie) throws Exception;

	// movie delete(삭제)
	int delete(int movie_no) throws Exception;

	// 영화 번호로 검색
	Movie findByMovieNo(int movie_no) throws Exception;

	// 영화 제목 검색
	List<Movie> findByMovieTitle(String movie_title) throws Exception;

	// 영화 장르 검색
	List<Movie> findByMovieGenre(String movie_genre) throws Exception;

}
