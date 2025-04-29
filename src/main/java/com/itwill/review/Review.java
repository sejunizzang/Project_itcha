package com.itwill.review;

public class Review {

	private int review_no;
	private String review_content;
	private Double review_rating;
	/************* FK ****************/
	private String userinfo_id;
	private int movie_no;
	
	public Review() {
		// TODO Auto-generated constructor stub
	}
	
	public Review(int review_no, String review_content, Double review_rating, String userinfo_id, int movie_no) {
		super();
		this.review_no = review_no;
		this.review_content = review_content;
		this.review_rating = review_rating;
		this.userinfo_id = userinfo_id;
		this.movie_no = movie_no;
	}

	public int getReview_no() {
		return review_no;
	}

	public void setReview_no(int review_no) {
		this.review_no = review_no;
	}

	public String getReview_content() {
		return review_content;
	}

	public void setReview_content(String review_content) {
		this.review_content = review_content;
	}

	public Double getReview_rating() {
		return review_rating;
	}

	public void setReview_rating(Double review_rating) {
		this.review_rating = review_rating;
	}

	public String getUserinfo_id() {
		return userinfo_id;
	}

	public void setUserinfo_id(String userinfo_id) {
		this.userinfo_id = userinfo_id;
	}

	public int getMovie_no() {
		return movie_no;
	}

	public void setMovie_no(int movie_no) {
		this.movie_no = movie_no;
	}

	
}
