package com.itwill.bookmark;

import java.util.ArrayList;
import java.util.List;

import org.apache.ibatis.io.Resources;
import org.apache.ibatis.session.SqlSession;
import org.apache.ibatis.session.SqlSessionFactory;
import org.apache.ibatis.session.SqlSessionFactoryBuilder;

import com.itwill.bookmark.mapper.BookmarkMapper;


public class BookmarkDaoImplMyBatis implements BookmarkDao {
	private SqlSessionFactory sqlSessionFactory;
	public BookmarkDaoImplMyBatis() throws Exception{
		this.sqlSessionFactory = 
				new SqlSessionFactoryBuilder()
				.build(Resources.getResourceAsStream("mybatis-config.xml"));
	}
	
	/*
	 * 보고싶어요에 영화 이미 존재하는지 여부
	 */
	@Override
	public int countByMovieNo(String sUserinfoId, int movieNo) throws Exception {
		SqlSession sqlSession= 
				sqlSessionFactory.openSession(true);
		BookmarkMapper bookmarkMapper = sqlSession.getMapper(BookmarkMapper.class);
		int count = bookmarkMapper.countByMovieNo(sUserinfoId, movieNo);
		return count;
	}
	
	/*
	 * bookmark insert
	 */
	@Override
	public int insertByMovieNo(String sUserinfoId, int movieNo) throws Exception {
		SqlSession sqlSession= 
				sqlSessionFactory.openSession(true);
		BookmarkMapper bookmarkMapper = sqlSession.getMapper(BookmarkMapper.class);
		int insertRowCount = bookmarkMapper.insertByMovieNo(sUserinfoId, movieNo);
		sqlSession.close();
		return insertRowCount;

	}


	/*
	 * bookmark list
	 */
	@Override
	public List<Bookmark> findByUserId(String sUserinfoId) throws Exception {
		List<Bookmark> bookmarkList = new ArrayList<Bookmark>();
		SqlSession sqlSession= 
				sqlSessionFactory.openSession(true);
		BookmarkMapper bookmarkMapper = sqlSession.getMapper(BookmarkMapper.class);
		bookmarkList = bookmarkMapper.findByUserId(sUserinfoId);
		sqlSession.close();
		return bookmarkList;
	}

	@Override
	public Bookmark findByBookmarkNo(int bookmarkNo) throws Exception {
		SqlSession sqlSession= 
				sqlSessionFactory.openSession(true);
		BookmarkMapper bookmarkMapper = sqlSession.getMapper(BookmarkMapper.class);
		Bookmark bookmark = bookmarkMapper.findByBookmarkNo(bookmarkNo);
		sqlSession.close();
		return bookmark;
	}
	
	
	/*
	 * bookmark 에서 영화 1개 delete
	 */
	@Override
	public int deleteByMovieNo(String sUserinfoId, int movieNo) throws Exception {
		SqlSession sqlSession= 
				sqlSessionFactory.openSession(true);
		BookmarkMapper bookmarkMapper = sqlSession.getMapper(BookmarkMapper.class);
		int deleteRowCount = bookmarkMapper.deleteByMovieNo(sUserinfoId, movieNo);
		sqlSession.close();
		return deleteRowCount;
	}

	
	/*
	 * bookmark 전체 delete
	 */
	@Override
	public int deleteByUserId(String sUserinfoId) throws Exception {
		SqlSession sqlSession= 
				sqlSessionFactory.openSession(true);
		BookmarkMapper bookmarkMapper = sqlSession.getMapper(BookmarkMapper.class);
		int deleteRowCount = bookmarkMapper.deleteByUserId(sUserinfoId);
		sqlSession.close();
		return deleteRowCount;
	}
	
}
