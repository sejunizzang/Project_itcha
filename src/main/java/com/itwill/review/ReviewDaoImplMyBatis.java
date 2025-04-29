package com.itwill.review;

import java.util.List;
import java.util.Map;

import org.apache.ibatis.io.Resources;
import org.apache.ibatis.session.SqlSession;
import org.apache.ibatis.session.SqlSessionFactory;
import org.apache.ibatis.session.SqlSessionFactoryBuilder;

import com.itwill.review.mapper.ReviewMapper;

public class ReviewDaoImplMyBatis implements ReviewDao {
	private SqlSessionFactory sqlSessionFactory;

	public ReviewDaoImplMyBatis() throws Exception {
		this.sqlSessionFactory = new SqlSessionFactoryBuilder()
				.build(Resources.getResourceAsStream("mybatis-config.xml"));
	}

	// 리뷰 생성
	@Override
	public int create(Review review) throws Exception {
		SqlSession sqlSession = sqlSessionFactory.openSession(true);
		ReviewMapper reviewMapper = sqlSession.getMapper(ReviewMapper.class);
		int rowCount = reviewMapper.insertReview(review);
		sqlSession.close();
		// 업데이트 되는 행 반환 (성공하면 1 실패하면 0 출력)
		return rowCount;
	}

	// 리뷰 수정
	@Override
	public int update(Review review) throws Exception {
		SqlSession sqlSession = sqlSessionFactory.openSession(true);
		ReviewMapper reviewMapper = sqlSession.getMapper(ReviewMapper.class);
		int rowCount = reviewMapper.updateReview(review);
		sqlSession.close();
		// 업데이트 되는 행 반환 (성공하면 1 실패하면 0 출력)
		return rowCount;
	}

	// 리뷰 삭제
	@Override
	public int remove(int reviewNo) throws Exception {
		SqlSession sqlSession = sqlSessionFactory.openSession(true);
		ReviewMapper reviewMapper = sqlSession.getMapper(ReviewMapper.class);
		int rowCount = reviewMapper.deleteReview(reviewNo);
		sqlSession.close();
		// 업데이트 되는 행 반환 (성공하면 1 실패하면 0 출력)
		return rowCount;
	}

	// 전체 리뷰 조회
	@Override
	public List<Review> findAllReviews() throws Exception {
		SqlSession sqlSession = sqlSessionFactory.openSession();
		ReviewMapper mapper = sqlSession.getMapper(ReviewMapper.class);
		List<Review> reviews = mapper.selectAllReviews();
		sqlSession.close();
		return reviews;
	}

	// 유저 리뷰 조회
	@Override
	public List<Review> findByUserinfoId(String userinfoId) throws Exception {
		SqlSession sqlSession = sqlSessionFactory.openSession();
		ReviewMapper mapper = sqlSession.getMapper(ReviewMapper.class);
		List<Review> reviews = mapper.selectReviewsByUserinfoId(userinfoId);
		sqlSession.close();
		return reviews;
	}

	// 영화 리뷰 조회
	@Override
	public List<Review> findByMovieNo(int movieNo) throws Exception {
		SqlSession sqlSession = sqlSessionFactory.openSession();
		ReviewMapper mapper = sqlSession.getMapper(ReviewMapper.class);
		List<Review> reviews = mapper.selectReviewsByMovieNo(movieNo);
		sqlSession.close();
		return reviews;
	}

}
