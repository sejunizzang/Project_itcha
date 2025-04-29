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

	int insert(String sUserinfoId, int movie_no) throws Exception;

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


	
	
//	/*
//	 * bookmark add update(상품에서카트추가시update)
//	 
//	int updateByProductNo(String sUserId, int p_no, int cart_qty) throws Exception;
//
//	//int updateByProductNo(Cart cart) throws Exception;
//
//	/*
//	 * cart update(카트리스트에서 수정)
//	 */
//	int updateByCartNo(int cart_no, int cart_qty) throws Exception;
//
//	//int updateByCartNo(Cart cart) throws Exception;
}