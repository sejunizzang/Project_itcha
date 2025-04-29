package com.itwill.bookmark;

import java.util.List;

public interface BookmarkDao {

	/*
	 * bookmark 영화 존재여부
	 */
	int countByMovieNo(String sUserinfoId, int movie_no) throws Exception;

	/*
	 * bookmark insert
	 */
	int insertByMovieNo(String sUserinfoId, int movie_no) throws Exception;

	/*
	 * bookmark list
	 */
	List<Bookmark> findByUserId(String userId) throws Exception;

	Bookmark findByBookmarkNo(int bookmark_no) throws Exception;

	/*
	 * bookmark 영화 하나 delete
	 */
	int deleteByMovieNo(int movie_no) throws Exception;

	/*
	 * bookmark 전체 delete
	 */
	int deleteByUserId(String sUserinfoId) throws Exception;

}