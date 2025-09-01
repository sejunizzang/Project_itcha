package com.itwill.movie;

import java.util.ArrayList;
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

	// 영화 전체 찾기(조회)
	@Override
	public List<Movie> findAllMovies() throws Exception {
		List<Movie> movieList = new ArrayList<Movie>();
		SqlSession sqlSession = sqlSessionFactory.openSession(true);
		MovieMapper movieMapper = sqlSession.getMapper(MovieMapper.class);
		movieList = movieMapper.findAllMovies();
		sqlSession.close();
		return movieList;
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

//영화 번호로 검색
	@Override
	public Movie searchByMovieNo(int movieNo) throws Exception {
		SqlSession sqlSession = sqlSessionFactory.openSession(true);
		MovieMapper movieMapper = sqlSession.getMapper(MovieMapper.class);
		Movie movie = movieMapper.searchByMovieNo(movieNo);
		sqlSession.close();
		return movie;
	}

	// 영화 제목으로 검색
	@Override
	public List<Movie> searchByMovieTitle(String movieTitle) throws Exception {
		List<Movie> movieList = new ArrayList<Movie>();
		SqlSession sqlSession = sqlSessionFactory.openSession(true);
		MovieMapper movieMapper = sqlSession.getMapper(MovieMapper.class);
		movieList = movieMapper.searchByMovieTitle(movieTitle);
		sqlSession.close();
		return movieList;
	}

//영화 장르로 검색
	@Override
	public List<Movie> searchByMovieGenre(String movieGenre) throws Exception {
		List<Movie> movieList = new ArrayList<Movie>();
		SqlSession sqlSession = sqlSessionFactory.openSession(true);
		MovieMapper movieMapper = sqlSession.getMapper(MovieMapper.class);
		movieList = movieMapper.searchByMovieGenre(movieGenre);
		sqlSession.close();
		return movieList;
	}
	
	//영화 제목 or 장르로 검색
	@Override
	public List<Movie> searchByMovieTitleOrGenre(String searchKeyword) throws Exception{
		List<Movie> movieList = new ArrayList<Movie>();
		SqlSession sqlSession = null;
		try {
		sqlSession = sqlSessionFactory.openSession(true);
		MovieMapper movieMapper = sqlSession.getMapper(MovieMapper.class);
		movieList=movieMapper.searchByMovieTitleOrGenre(searchKeyword);
		}catch (Exception e){
			e.printStackTrace();
			throw e;
		}finally {
			if(sqlSession !=null) {
				sqlSession.close();
			}
		}
			return movieList;
		
	}
	
	/*
	 * 영화 제목 중복 확인
	 */
	@Override
	public boolean isExistByTitle(String movieTitle) throws Exception {
		SqlSession sqlSession = sqlSessionFactory.openSession();
		MovieMapper movieMapper = sqlSession.getMapper(MovieMapper.class);
		int count = movieMapper.countByTitle(movieTitle);
		sqlSession.close();
		
		return count > 0;
	}

	// 슬라이더용 영화만 조회
	@Override
	public List<Movie> selectSliderMovies() throws Exception {
	    List<Movie> movieList = new ArrayList<>();
	    SqlSession sqlSession = null;

	    try {
	        sqlSession = sqlSessionFactory.openSession(true);
	        MovieMapper movieMapper = sqlSession.getMapper(MovieMapper.class);
	        movieList = movieMapper.selectSliderMovies();
	    } catch (Exception e) {
	        e.printStackTrace();
	        throw e;
	    } finally {
	        if (sqlSession != null) {
	            sqlSession.close();
	        }
	    }

	    return movieList;
	}


}
