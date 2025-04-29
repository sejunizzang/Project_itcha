package com.itwill.movie;

import lombok.Builder;

@Builder
public class Movie {

	private int movieNo;
	private String movieTitle;
	private String movieContent;
	private String movieDetail;
	private String movieGenre;
	private int movieRunningtime;
	private int moviePrice;
	private String movieImg;

	public Movie() {
		// TODO Auto-generated constructor stub
	}

	public Movie(int movieNo, String movieTitle, String movieContent, String movieDetail, String movieGenre,
			int movieRunningtime, int moviePrice, String movieImg) {
		super();
		this.movieNo = movieNo;
		this.movieTitle = movieTitle;
		this.movieContent = movieContent;
		this.movieDetail = movieDetail;
		this.movieGenre = movieGenre;
		this.movieRunningtime = movieRunningtime;
		this.moviePrice = moviePrice;
		this.movieImg = movieImg;
	}

	public int getMovieNo() {
		return movieNo;
	}

	public void setMovieNo(int movieNo) {
		this.movieNo = movieNo;
	}

	public String getMovieTitle() {
		return movieTitle;
	}

	public void setMovieTitle(String movieTitle) {
		this.movieTitle = movieTitle;
	}

	public String getMovieContent() {
		return movieContent;
	}

	public void setMovieContent(String movieContent) {
		this.movieContent = movieContent;
	}

	public String getMovieDetail() {
		return movieDetail;
	}

	public void setMovieDetail(String movieDetail) {
		this.movieDetail = movieDetail;
	}

	public String getMovieGenre() {
		return movieGenre;
	}

	public void setMovieGenre(String movieGenre) {
		this.movieGenre = movieGenre;
	}

	public int getMovieRunningtime() {
		return movieRunningtime;
	}

	public void setMovieRunningtime(int movieRunningtime) {
		this.movieRunningtime = movieRunningtime;
	}

	public int getMoviePrice() {
		return moviePrice;
	}

	public void setMoviePrice(int moviePrice) {
		this.moviePrice = moviePrice;
	}

	public String getMovieImg() {
		return movieImg;
	}

	public void setMovieImg(String movieImg) {
		this.movieImg = movieImg;
	}

	@Override
	public String toString() {
		return "Movie [movieNo=" + movieNo + ", movieTitle=" + movieTitle + ", movieContent=" + movieContent
				+ ", movieDetail=" + movieDetail + ", movieGenre=" + movieGenre + ", movieRunningtime="
				+ movieRunningtime + ", moviePrice=" + moviePrice + ", movieImg=" + movieImg + "]";
	}

	

}
