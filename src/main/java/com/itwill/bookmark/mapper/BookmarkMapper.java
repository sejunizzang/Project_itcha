package com.itwill.bookmark.mapper;

import java.util.List;

import org.apache.ibatis.annotations.Delete;
import org.apache.ibatis.annotations.Insert;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.ResultMap;
import org.apache.ibatis.annotations.Select;

import com.itwill.bookmark.Bookmark;

public interface BookmarkMapper {

	/*
	 * 보고싶어요에 영화 이미 존재하는지 여부
	 */
	@Select("select count(*) as m_count from bookmark where userinfo_id=#{userinfo_id} and movie_no=#{movie_no}")
	int countByMovieNo(@Param("userinfo_id") String sUserinfoId, @Param("movie_no") int movie_no) throws Exception;
	
	/*
	 * bookmark insert
	 */
	//@Insert("insert into cart(cart_no,cart_qty,p_no,userid) values(cart_cart_no_SEQ.nextval,#{cart_qty},#{p_no},#{userid})")
	//int insert(Cart cart) throws Exception;
	@Insert("insert into bookmark(bookmark_no, userinfo_id, movie_no) values(bookmark_bookmark_no_SEQ.nextval, #{userinfo_id}, #{movie_no})")
	int insertByMovieNo(@Param("userinfo_id") String sUserinfoId, @Param("movie_no")  int movie_no) throws Exception;
	

	/*
	 * bookmark 전체 list
	 */
	@ResultMap("bookmarkResultMap")
	@Select("select b.*, m.* from bookmark b join movie m on b.movie_no = m.movie_no where userinfo_id = #{userinfo_id}")
	List<Bookmark> findByUserId(@Param("userinfo_id") String userId) throws Exception;
	
	@ResultMap("bookmarkResultMap")
	@Select("select * from bookmark b join movie m on b.movie_no = m.movie_no where bookmark_no = #{bookmark_no}")
	Bookmark findByBookmarkNo(@Param("bookmark_no") int bookmark_no) throws Exception;
	
	/*
	 * bookmark 1개 delete
	 */
	@Delete("delete from bookmark where userinfo_id = #{userinfo_id} and movie_no = #{movie_no}")
	int deleteByMovieNo(@Param("movie_no") int movie_no) throws Exception;

	/*
	 * bookmark 전체 delete
	 */
	@Delete("delete from bookmark where userinfo_id = #{userinfo_id}")
	int deleteByUserId(@Param("userinfo_id") String sUserinfoId) throws Exception;
	

}