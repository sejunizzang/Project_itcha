package com.itwill.purchase;

import java.util.Date;

public class Purchase {
	private int purchase_no;
	/************** FK ***************/
	private String userinfo_id;
	private int movie_no;
	private int movie_price;
	/*********************************/
	private Date purchase_date;
	
	public Purchase() {
		// TODO Auto-generated constructor stub
	}

	public Purchase(int purchase_no, String userinfo_id, int movie_no, int movie_price, Date purchase_date) {
		super();
		this.purchase_no = purchase_no;
		this.userinfo_id = userinfo_id;
		this.movie_no = movie_no;
		this.movie_price = movie_price;
		this.purchase_date = purchase_date;
	}
	
	public int getPurchase_no() {
		return purchase_no;
	}

	public void setPurchase_no(int purchase_no) {
		this.purchase_no = purchase_no;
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

	public int getMovie_price() {
		return movie_price;
	}

	public void setMovie_price(int movie_price) {
		this.movie_price = movie_price;
	}

	public Date getPurchase_date() {
		return purchase_date;
	}

	public void setPurchase_date(Date purchase_date) {
		this.purchase_date = purchase_date;
	}

	@Override
	public String toString() {
		return "Purchase [purchase_no=" + purchase_no + ", userinfo_id=" + userinfo_id + ", movie_no=" + movie_no
				+ ", movie_price=" + movie_price + ", purchase_date=" + purchase_date + "]";
	}
	
	
}
