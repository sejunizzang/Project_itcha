package com.itwill.purchase;

import java.util.Date;

public class Purchase {
	private int purchaseNo;
	/************** FK ***************/
	private String userinfoId;
	private int movieNo;
	private int moviePrice;
	/*********************************/
	private Date purchaseDate;

	// 영화제목 (조회용으로만 사용할 필드)
	private String movieTitle;

	public Purchase() {
		// TODO Auto-generated constructor stub
	}

	public Purchase(int purchaseNo, String userinfoId, int movieNo, int moviePrice, Date purchaseDate) {
		super();
		this.purchaseNo = purchaseNo;
		this.userinfoId = userinfoId;
		this.movieNo = movieNo;
		this.moviePrice = moviePrice;
		this.purchaseDate = purchaseDate;
	}

	@Override
	public String toString() {
		return "Purchase [purchaseNo=" + purchaseNo + ", userinfoId=" + userinfoId + ", movieNo=" + movieNo
				+ ", moviePrice=" + moviePrice + ", purchaseDate=" + purchaseDate + ", movieTitle=" + movieTitle + "]";
	}

	public int getPurchaseNo() {
		return purchaseNo;
	}

	public void setPurchaseNo(int purchaseNo) {
		this.purchaseNo = purchaseNo;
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

	public int getMoviePrice() {
		return moviePrice;
	}

	public void setMoviePrice(int moviePrice) {
		this.moviePrice = moviePrice;
	}

	public Date getPurchaseDate() {
		return purchaseDate;
	}

	public void setPurchaseDate(Date purchaseDate) {
		this.purchaseDate = purchaseDate;
	}
	
	public String getMovieTitle() {
		return movieTitle;
	}
	
	public void setMovieTitle(String movieTitle) {
		this.movieTitle = movieTitle;
	}

}
