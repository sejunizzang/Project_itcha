package com.itwill.movie;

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
		
		Movie insertMovie = Movie.builder()
				.movieTitle("리틀 포레스트")
				.movieContent("뜻대로 되지 않는 지난한 일상을 잠시 멈추고 고향으로 돌아온 혜원. 오랜 친구인 재하와 은숙과 함께 직접 키운 농작물로 한 끼 한 끼를 만들어 먹으며 특별한 사계절을 보낸다.")
				.movieDetail("김태리, 류준열, 문소리, 진기주, 전국향, 장재희, 박원상, 정준원, 강혜은, 강민지, 김현지")
				.movieGenre("드라마")
				.movieRunningtime(103)
				.moviePrice(6050)
				.movieImg("img/LittleForest.png")
				.build();
		int insertResult = movieDao.insert(insertMovie);
		System.out.println("Movie 등록: " + insertResult);
	}
	
	@Test
	public void testUpdate() throws Exception {
		
		Movie updateMovie = Movie.builder()
				.movieNo(2)
				.movieTitle("리틀 포레스트")
				.movieContent("뜻대로 되지 않는 지난한 일상을 잠시 멈추고 고향으로 돌아온 혜원. 오랜 친구인 재하와 은숙과 함께 직접 키운 농작물로 한 끼 한 끼를 만들어 먹으며 특별한 사계절을 보낸다.")
				.movieDetail("김태리, 류준열, 문소리, 진기주, 전국향, 장재희, 박원상, 정준원, 강혜은, 강민지, 김현지")
				.movieGenre("드라마")
				.movieRunningtime(103)
				.moviePrice(6500)
				.movieImg("img/LittleForest.png")
				.build();
		int updateResult = movieDao.update(updateMovie);
		System.out.println("Movie 수정: " + updateResult);
	}
	
	@Test
	public void testDelete() throws Exception {
		int deleteResult = movieDao.delete(3);
		System.out.println("Movie 삭제: " + deleteResult);
	}
}
