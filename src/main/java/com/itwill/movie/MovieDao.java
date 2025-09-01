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
	int delete(int movieNo) throws Exception;

	// 영화 번호로 검색
	Movie searchByMovieNo(int movieNo) throws Exception;

	// 영화 제목 검색
	List<Movie> searchByMovieTitle(String movieTitle) throws Exception;

	// 영화 장르 검색
	List<Movie> searchByMovieGenre(String movieGenre) throws Exception;
	
	//영화 제목 or 장르로 검색
	List<Movie> searchByMovieTitleOrGenre(String searchKeyword) throws Exception;
	
	//중복등록되어있는 영화 있는지 확인
	boolean isExistByTitle(String movieTitle) throws Exception;

	//isSlider='Y' 영화만 조회
	List<Movie> selectSliderMovies() throws Exception;
}
