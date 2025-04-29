package com.itwill.movie;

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
			return movieDao.findByMovieNo(movieNo);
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

	
	}

