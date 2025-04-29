package com.itwill.movie;

import java.util.List;

import org.apache.ibatis.io.Resources;
import org.apache.ibatis.session.SqlSession;
import org.apache.ibatis.session.SqlSessionFactory;
import org.apache.ibatis.session.SqlSessionFactoryBuilder;

import com.itwill.admin.mapper.AdminMapper;
import com.itwill.movie.mapper.MovieMapper;

public class MovieDaoImplMyBatis implements MovieDao {
	private SqlSessionFactory sqlSessionFactory;
	
	public MovieDaoImplMyBatis() throws Exception {
		this.sqlSessionFactory = new SqlSessionFactoryBuilder()
				.build(Resources.getResourceAsStream("mybatis-config.xml"));
	}
	
	/*
	 * 새로운 영화 등록
	 */
	@Override
	public int insert(Movie movie) throws Exception {
		SqlSession sqlSession = sqlSessionFactory.openSession(true);
		MovieMapper movieMapper = sqlSession.getMapper(MovieMapper.class);
		int insertResult = movieMapper.insert(movie);
		sqlSession.close();
		
		return insertResult;
	}

	@Override
	public List<Movie> findAllMovies() throws Exception {
		// TODO Auto-generated method stub
		return null;
	}
	
	/*
	 * 등록되어있는 영화 정보 수정
	 */
	@Override
	public int update(Movie movie) throws Exception {
		SqlSession sqlSession = sqlSessionFactory.openSession(true);
		MovieMapper movieMapper = sqlSession.getMapper(MovieMapper.class);
		int updateResult = movieMapper.update(movie);
		sqlSession.close();
		
		return updateResult;
	}
	
	/*
	 * 영화 삭제
	 */
	@Override
	public int delete(int movieNo) throws Exception {
		SqlSession sqlSession = sqlSessionFactory.openSession(true);
		MovieMapper movieMapper = sqlSession.getMapper(MovieMapper.class);
		int deleteResult = movieMapper.delete(movieNo);
		sqlSession.close();
		
		return deleteResult;
	}

	@Override
	public Movie findByMovieNo(int movieNo) throws Exception {
		// TODO Auto-generated method stub
		return null;
	}

	@Override
	public List<Movie> findByMovieTitle(String movieTitle) throws Exception {
		// TODO Auto-generated method stub
		return null;
	}

	@Override
	public List<Movie> findByMovieGenre(String movieGenre) throws Exception {
		// TODO Auto-generated method stub
		return null;
	}
	
	
	
}
