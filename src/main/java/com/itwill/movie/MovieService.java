package com.itwill.movie;

import java.util.ArrayList;
import java.util.List;

public class MovieService {

	private MovieDao movieDao;
	public MovieService() throws Exception{
		movieDao=new MovieDaoImplMyBatis();
	}
		// 전체 영화 보기
		public List<Movie> movieList() throws Exception {
			return movieDao.findAllMovies();
		}
		
		// 영화 상세보기
		public Movie movieDetail(int movieNo) throws Exception {
			return movieDao.searchByMovieNo(movieNo);
		}
		 
		//영화 추가
		public int movieInsert(Movie movie) throws Exception {
			return movieDao.insert(movie);
		}
 		//영화 수정
		public int movieUpdate(Movie movie) throws Exception {
			return movieDao.update(movie);
		}
		//영화 삭제
		public int movieDelete(int movieNo) throws Exception {
			return movieDao.delete(movieNo);
		}
		
		//영화 전체 조회
		public List<Movie> findAllMovies() throws Exception {
			List<Movie> foundMovies = movieDao.findAllMovies();	
			return foundMovies;
		}
		
		//영화 번호 검색 
		public Movie searchByMovieNo(int movieNo) throws Exception {
		return movieDao.searchByMovieNo(movieNo);	
		
		}
		//영화 제목 검색 
		public List<Movie> searchByMovieTitle(String searchKeyword) throws Exception {
			List<Movie> foundMovies = movieDao.searchByMovieTitle(searchKeyword);	
			return foundMovies;
		}
		//영화 장르 검색 
		public List<Movie> searchByMovieGenre(String searchKeyword) throws Exception {
			List<Movie> foundMovies = movieDao.searchByMovieGenre(searchKeyword);	
			return foundMovies;
		}
		
		//영화 제목 or 장르 검색
		public List<Movie> searchByMovieTitleOrGenre(String searchKeyword) throws Exception {
			if(searchKeyword == null || searchKeyword.trim().isEmpty()) {
				System.out.println("검색어가 비어있습니다");
				return new ArrayList<>();
			}
			List<Movie> foundMovies = movieDao.searchByMovieTitleOrGenre(searchKeyword);
			return foundMovies;
			
		}
		
		public boolean isExistByTitle(String title) throws Exception {
			return movieDao.isExistByTitle(title);
		}
		
		//슬라이더 영화 조회
		public List<Movie> selectSliderMovies() throws Exception {
		    List<Movie> sliderMovies = movieDao.selectSliderMovies();
		    
		    if (sliderMovies == null || sliderMovies.isEmpty()) {
		        System.out.println("슬라이더 영화가 없습니다");
		        return new ArrayList<>();
		    }

		    return sliderMovies;
		}
	}

