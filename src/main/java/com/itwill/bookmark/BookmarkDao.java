package com.itwill.bookmark;

import java.util.List;

public interface BookmarkDao {

	/*
	 * bookmark 영화 존재여부
	 */
	int countByMovieNo(String sUserinfoId, int movieNo) throws Exception;

	/*
	 * bookmark insert
	 */
	int insertByMovieNo(String sUserinfoId, int movieNo) throws Exception;

	/*
	 * bookmark list
	 */
	List<Bookmark> findByUserId(String sUserinfoId) throws Exception;

	Bookmark findByBookmarkNo(int bookmarkNo) throws Exception;

	/*
	 * bookmark 영화 하나 delete
	 */
	int deleteByMovieNo(String sUserinfoId, int movieNo) throws Exception;

	/*
	 * bookmark 전체 delete
	 */
	int deleteByUserId(String sUserinfoId) throws Exception;

}