package com.itwill.movie;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.util.List;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

public class MovieTestMain {
	MovieDao movieDao;
	@BeforeEach
	void setUp() throws Exception {
		movieDao = new MovieDaoImplMyBatis();
	}
	
	@Test
	public void testInsert() throws Exception {
		
		Movie insertMovie = new Movie();
		insertMovie.setMovieTitle("리틀 포레스트");
		insertMovie.setMovieContent("뜻대로 되지 않는 지난한 일상을 잠시 멈추고 고향으로 돌아온 혜원. 오랜 친구인 재하와 은숙과 함께 직접 키운 농작물로 한 끼 한 끼를 만들어 먹으며 특별한 사계절을 보낸다.");
		insertMovie.setMovieDetail("김태리, 류준열, 문소리, 진기주, 전국향, 장재희, 박원상, 정준원, 강혜은, 강민지, 김현지");
		insertMovie.setMovieGenre("드라마");
		insertMovie.setMovieRunningtime(103);
		insertMovie.setMoviePrice(6050);
		insertMovie.setMovieImg("img/LittleForest.png");

		int insertResult = movieDao.insert(insertMovie);
		System.out.println("Movie 등록: " + insertResult);
		assertEquals(5, insertResult);
	}
	
	@Test
	public void testUpdate() throws Exception {
		
		Movie updateMovie = new Movie();
		updateMovie.setMovieNo(3);
		updateMovie.setMovieTitle("리틀 포레스트");
		updateMovie.setMovieContent("뜻대로 되지 않는 지난한 일상을 잠시 멈추고 고향으로 돌아온 혜원. 오랜 친구인 재하와 은숙과 함께 직접 키운 농작물로 한 끼 한 끼를 만들어 먹으며 특별한 사계절을 보낸다.");
		updateMovie.setMovieDetail("김태리, 류준열, 문소리, 진기주, 전국향, 장재희, 박원상, 정준원, 강혜은, 강민지, 김현지");
		updateMovie.setMovieGenre("드라마");
		updateMovie.setMovieRunningtime(103);
		updateMovie.setMoviePrice(6500);
		updateMovie.setMovieImg("img/LittleForest.png");

		int updateResult = movieDao.update(updateMovie);
		System.out.println("Movie 수정: " + updateResult);
	}
	
	@Test
	public void testDelete() throws Exception {
		int deleteResult = movieDao.delete(10);
		System.out.println("Movie 삭제: " + deleteResult);
	}
	//영화 목록 전체보기
	@Test
	public void testfindAllMovies()  throws Exception {
		System.out.println("=== findAllMovies 테스트 ===");
		List<Movie> movieList = movieDao.findAllMovies();
		assertNotNull(movieList);
		for(Movie movie : movieList) {
			System.out.println(movie.getMovieTitle()+"\t");
			
		}
	}
	//영화 번호로 검색
	@Test
	public void testsearchByMovieNo() throws Exception {
		System.out.println("=== testsearchByMovieNo 테스트 ===");
		Movie movie = movieDao.searchByMovieNo(5);
		assertNotNull(movie);
		assertEquals(5, movie.getMovieNo());
		System.out.println("-해당번호 제목:"+movie.getMovieNo()+","+movie.getMovieTitle());
	}
	//영화 제목으로 검색 
	@Test
	public void testsearchByMovieTitle() throws Exception {
		System.out.println("=== testsearchByMovieTitle 테스트 ===");
		String testKeyword ="리틀";
		List<Movie> movieList= movieDao.searchByMovieTitle(testKeyword);
		System.out.println("--검색된 영화 확인--");
		for(Movie movie : movieList) {
			System.out.println("-영화제목:"+movie.getMovieTitle());
		}
	}
		//영화 장르로 검색 
		@Test
		public void testsearchByMovieGenre() throws Exception {
			System.out.println("=== testsearchByMovieGenre 테스트 ===");
			String testKeyword ="액션";
			List<Movie> movieList= movieDao.searchByMovieGenre(testKeyword);
			System.out.println("--검색된 영화 확인--");
			for(Movie movie : movieList) {
				System.out.println("-영화제목:"+movie.getMovieGenre()+"\t"+movie.getMovieTitle());
			}
	}
	
	
}
