package com.itwill.movie;

public class Movie {

	private int movie_no;
	private String movie_title;
	private String movie_content;
	private String movie_detail;
	private String movie_genre;
	private int movie_runningtime;
	private int movie_price;
	private String movie_img;

	public Movie() {
		// TODO Auto-generated constructor stub
	}

	public Movie(int movie_no, String movie_title, String movie_content, String movie_detail, String movie_genre,
			int movie_runningtime, int movie_price, String movie_img) {
		super();
		this.movie_no = movie_no;
		this.movie_title = movie_title;
		this.movie_content = movie_content;
		this.movie_detail = movie_detail;
		this.movie_genre = movie_genre;
		this.movie_runningtime = movie_runningtime;
		this.movie_price = movie_price;
		this.movie_img = movie_img;
	}

	public int getMovie_no() {
		return movie_no;
	}

	public void setMovie_no(int movie_no) {
		this.movie_no = movie_no;
	}

	public String getMovie_title() {
		return movie_title;
	}

	public void setMovie_title(String movie_title) {
		this.movie_title = movie_title;
	}

	public String getMovie_content() {
		return movie_content;
	}

	public void setMovie_content(String movie_content) {
		this.movie_content = movie_content;
	}

	public String getMovie_detail() {
		return movie_detail;
	}

	public void setMovie_detail(String movie_detail) {
		this.movie_detail = movie_detail;
	}

	public String getMovie_genre() {
		return movie_genre;
	}

	public void setMovie_genre(String movie_genre) {
		this.movie_genre = movie_genre;
	}

	public int getMovie_runningtime() {
		return movie_runningtime;
	}

	public void setMovie_runningtime(int movie_runningtime) {
		this.movie_runningtime = movie_runningtime;
	}

	public int getMovie_price() {
		return movie_price;
	}

	public void setMovie_price(int movie_price) {
		this.movie_price = movie_price;
	}

	public String getMovie_img() {
		return movie_img;
	}

	public void setMovie_img(String movie_img) {
		this.movie_img = movie_img;
	}

	@Override
	public String toString() {
		return "Movie [movie_no=" + movie_no + ", movie_title=" + movie_title + ", movie_content=" + movie_content
				+ ", movie_detail=" + movie_detail + ", movie_genre=" + movie_genre + ", movie_runningtime="
				+ movie_runningtime + ", movie_price=" + movie_price + ", movie_img=" + movie_img + "]";
	}

}
