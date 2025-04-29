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
		this.sqlSessionFactory =
				new SqlSessionFactoryBuilder()
						.build(Resources.getResourceAsStream("mybatis-config.xml"));
	}

	/*
	 * 리뷰 추가
	 */
	@Override
	public int create(Review review) throws Exception {
		SqlSession sqlSession = sqlSessionFactory.openSession(true);
		ReviewMapper reviewMapper = sqlSession.getMapper(ReviewMapper.class);
		int rowCount = reviewMapper.insertReview(review);
		sqlSession.close();
		return rowCount;
	}

	/*
	 * 리뷰 수정
	 */
	@Override
	public int update(Review review) throws Exception {
		SqlSession sqlSession = sqlSessionFactory.openSession(true);
		ReviewMapper reviewMapper = sqlSession.getMapper(ReviewMapper.class);
		int rowCount = reviewMapper.updateReview(review);
		sqlSession.close();
		return rowCount;
	}

	/*
	 * 리뷰 삭제
	 */
	@Override
	public int remove(int review_no) throws Exception {
		SqlSession sqlSession = sqlSessionFactory.openSession(true);
		ReviewMapper reviewMapper = sqlSession.getMapper(ReviewMapper.class);
		int rowCount = reviewMapper.deleteReview(review_no);
		sqlSession.close();
		return rowCount;
	}

	
} 
