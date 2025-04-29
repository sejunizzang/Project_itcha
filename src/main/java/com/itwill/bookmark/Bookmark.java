
package com.itwill.bookmark;

import com.itwill.movie.Movie;

public class Bookmark {

	private int bookmarkNo;

	/******** FK **********/
	private String userinfoId;

	/******** FK **********/
	private Movie movie;

	public Bookmark() {
		// TODO Auto-generated constructor stub
	}

	public Bookmark(int bookmarkNo, String userinfoId, Movie movie) {
		super();
		this.bookmarkNo = bookmarkNo;
		this.userinfoId = userinfoId;
		this.movie = movie;
	}

	public int getBookmarkNo() {
		return bookmarkNo;
	}

	public void setBookmarkNo(int bookmarkNo) {
		this.bookmarkNo = bookmarkNo;
	}

	public String getUserinfoId() {
		return userinfoId;
	}

	public void setUserinfoId(String userinfoId) {
		this.userinfoId = userinfoId;
	}

	public Movie getMovie() {
		return movie;
	}

	public void setMovie(Movie movie) {
		this.movie = movie;
	}

	@Override
	public String toString() {
		return "Bookmark [bookmarkNo=" + bookmarkNo + ", userinfoId=" + userinfoId + ", movie=" + movie + "]";
	}
	
	

}
