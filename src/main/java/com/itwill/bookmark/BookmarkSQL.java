package com.itwill.bookmark;

public class BookmarkSQL {
	
	/*****************************************************
	BOOKMARK_INSERT (찜하기에 영화 추가)
	*****************************************************/
	public static final String BOOKMARK_INSERT = "insert into bookmark(bookmark_no, userinfo_id, movie_no) values(bookmark_bookmark_no_SEQ.nextval, ?, ?)";
	
	/*****************************************************
	BOOKMARK_SELECT_BY_USERINFO_ID (회원ID로 전체 보고싶어요 목록 보기)
	*****************************************************/
	public static final String BOOKMARK_SELECT_BY_USERINFO_ID = "select b.*, m.* from bookmark b join movie m on b.movie_no = m.movie_no where userinfo_id = ?";
	
	/*****************************************************
	BOOKMARK_SELECT_BY_BOOKMARK_NO (보고싶어요 목록에서 영화 하나 가져오기)
	*****************************************************/
	public static final String BOOKMARK_SELECT_BY_BOOKMARK_NO = "select * from bookmark b join movie m on b.movie_no = m.movie_no where bookmark_no = ?";
	
	/*****************************************************
	BOOKMARK_COUNT_BY_USERINFO_ID_MOVIE_NO (보고싶어요 목록에 영화 있는지 여부)
	 *****************************************************/
	public static final String BOOKMARK_COUNT_BY_USERINFO_ID_MOVIE_NO = "select count(*) as m_count from bookmark where userinfo_id=? and movie_no=?";
	
	 /*****************************************************
	BOOKMARK_DELETE_BY_MOVIE_NO (보고싶어요 목록에서 영화 하나 삭제하기)
	 *****************************************************/
	public static final String BOOKMARK_DELETE_BY_MOVIE_NO = "delete from bookmark where userinfo_id = ? and movie_no = ?";
	
	 /*****************************************************
	BOOKMARK_DELETE_BY_USERINFO_ID (한 회원의 보고싶어요 전체 삭제하기)
	 *****************************************************/
	public static final String BOOKMARK_DELETE_BY_USERINFO_ID = "delete from bookmark where userinfo_id = ?";

	
}
