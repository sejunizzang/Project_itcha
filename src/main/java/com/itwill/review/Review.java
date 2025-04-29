package com.itwill.review;

public class Review {

	private int reviewNo;
	private String reviewContent;
	private Double reviewRating;
	/************* FK ****************/
	private String userinfoId;
	private int movieNo;

	public Review() {
		// TODO Auto-generated constructor stub
	}

	public Review(int reviewNo, String reviewContent, Double reviewRating, String userinfoId, int movieNo) {
		super();
		this.reviewNo = reviewNo;
		this.reviewContent = reviewContent;
		this.reviewRating = reviewRating;
		this.userinfoId = userinfoId;
		this.movieNo = movieNo;
	}

	public int getReviewNo() {
		return reviewNo;
	}

	public void setReviewNo(int reviewNo) {
		this.reviewNo = reviewNo;
	}

	public String getReviewContent() {
		return reviewContent;
	}

	public void setReviewContent(String reviewContent) {
		this.reviewContent = reviewContent;
	}

	public Double getReviewRating() {
		return reviewRating;
	}

	public void setReviewRating(Double reviewRating) {
		this.reviewRating = reviewRating;
	}

	public String getUserinfoId() {
		return userinfoId;
	}

	public void setUserinfoId(String userinfoId) {
		this.userinfoId = userinfoId;
	}

	public int getMovieNo() {
		return movieNo;
	}

	public void setMovieNo(int movieNo) {
		this.movieNo = movieNo;
	}

	@Override
	public String toString() {
		return "Review [reviewNo=" + reviewNo + ", reviewContent=" + reviewContent + ", reviewRating=" + reviewRating
				+ ", userinfoId=" + userinfoId + ", movieNo=" + movieNo + "]";
	}

}
