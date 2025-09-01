package com.itwill.bookmark;

import java.util.List;
public class BookmarkService {
	private BookmarkDao bookmarkDao;
	public BookmarkService() throws Exception {
		bookmarkDao = new BookmarkDaoImplMyBatis();
	}
	
	/*
	 * 찜 중복 여부 확인 후 목록에 추가
	 */
	public int addBookmark(String sUserinfoId, int movieNo)throws Exception {
		int count = bookmarkDao.countByMovieNo(sUserinfoId, movieNo);
		
		if(count > 0) {
			return 0;
		}
		
		return bookmarkDao.insertByMovieNo(sUserinfoId, movieNo);
	}
	

	
	/*
	 * 보고싶어요 목록 보기
	 */
	public List<Bookmark> getBookmarkByUserId(String sUserinfoId) throws Exception{
		return bookmarkDao.findByUserId(sUserinfoId);
	}
	
	/*
	 * 보고싶어요 영화 1개 보기
	 */
	public Bookmark getBookmarkByBookmarkNo(int bookmarkNo) throws Exception{
		return bookmarkDao.findByBookmarkNo(bookmarkNo);
	}
	
	/*
	 * 보고싶어요 영화 1개 삭제
	 */
	public int deleteBookmarkByMovieNo(String sUserinfoId, int movieNo) throws Exception{
		return bookmarkDao.deleteByMovieNo(sUserinfoId, movieNo);
	}
	
	/*
	 * 회원 1명 보고싶어요 전체 삭제
	 */
	public int deleteBookmarkByUserId(String sUserinfoId)throws Exception {
		return bookmarkDao.deleteByUserId(sUserinfoId);
	}
}
