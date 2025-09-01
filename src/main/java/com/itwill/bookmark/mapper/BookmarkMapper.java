package com.itwill.bookmark.mapper;

import java.util.List;

import org.apache.ibatis.annotations.Delete;
import org.apache.ibatis.annotations.Insert;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.ResultMap;
import org.apache.ibatis.annotations.Select;
import org.apache.ibatis.annotations.SelectKey;

import com.itwill.bookmark.Bookmark;

public interface BookmarkMapper {

	/*
	 * 보고싶어요에 영화 이미 존재하는지 여부
	 */
	@Select("select count(*) as m_count from bookmark where userinfo_id=#{userinfoId} and movie_no=#{movieNo}")
	int countByMovieNo(@Param("userinfoId") String sUserinfoId, @Param("movieNo") int movieNo) throws Exception;
	
	/*
	 * bookmark insert
	 */
	@Insert("insert into bookmark(bookmark_no, userinfo_id, movie_no) values(#{bookmarkNo}, #{userinfoId}, #{movieNo})")
	@SelectKey(
			before=true,
			resultType = java.lang.Integer.class,
			keyProperty = "bookmarkNo",
			statement = "select bookmark_bookmark_no_SEQ.nextval from dual"
			)
	int insertByMovieNo(@Param("userinfoId") String sUserinfoId, @Param("movieNo")  int movieNo) throws Exception;
	

	/*
	 * bookmark 전체 list
	 */
	@ResultMap("bookmarkResultMap")
	@Select("select b.*, m.* from bookmark b join movie m on b.movie_no = m.movie_no where userinfo_id = #{userinfoId}")
	List<Bookmark> findByUserId(@Param("userinfoId") String sUserinfoId) throws Exception;
	
	@ResultMap("bookmarkResultMap")
	@Select("select * from bookmark b join movie m on b.movie_no = m.movie_no where bookmark_no = #{bookmarkNo}")
	Bookmark findByBookmarkNo(@Param("bookmarkNo") int bookmarkNo) throws Exception;
	
	/*
	 * bookmark 1개 delete
	 */
	@Delete("delete from bookmark where userinfo_id = #{userinfoId} and movie_no = #{movieNo}")
	int deleteByMovieNo(@Param("userinfoId") String sUserinfoId, @Param("movieNo") int movieNo) throws Exception;

	/*
	 * bookmark 전체 delete
	 */
	@Delete("delete from bookmark where userinfo_id = #{userinfoId}")
	int deleteByUserId(@Param("userinfoId") String sUserinfoId) throws Exception;
	

}