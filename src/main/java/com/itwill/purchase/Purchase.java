package com.itwill.purchase;

import java.util.Date;

public class Purchase {
	private int purchase_No;
	/************** FK ***************/
	private String userinfo_Id;
	private int movie_No;
	private int movie_Price;
	/*********************************/
	private Date purchase_Date;
	
	public Purchase() {
		// TODO Auto-generated constructor stub
	}

	
	
	public Purchase(int purchase_No, String userinfo_Id, int movie_No, int movie_Price, Date purchase_Date) {
		super();
		this.purchase_No = purchase_No;
		this.userinfo_Id = userinfo_Id;
		this.movie_No = movie_No;
		this.movie_Price = movie_Price;
		this.purchase_Date = purchase_Date;
	}

	

	public int getPurchase_No() {
		return purchase_No;
	}



	public void setPurchase_No(int purchase_No) {
		this.purchase_No = purchase_No;
	}



	public String getUserinfo_Id() {
		return userinfo_Id;
	}



	public void setUserinfo_Id(String userinfo_Id) {
		this.userinfo_Id = userinfo_Id;
	}



	public int getMovie_No() {
		return movie_No;
	}



	public void setMovie_No(int movie_No) {
		this.movie_No = movie_No;
	}



	public int getMovie_Price() {
		return movie_Price;
	}



	public void setMovie_Price(int movie_Price) {
		this.movie_Price = movie_Price;
	}



	public Date getPurchase_Date() {
		return purchase_Date;
	}



	public void setPurchase_Date(Date purchase_Date) {
		this.purchase_Date = purchase_Date;
	}



	@Override
	public String toString() {
		return "Purchase [purchase_No=" + purchase_No + ", userinfo_Id=" + userinfo_Id + ", movie_No=" + movie_No
				+ ", movie_Price=" + movie_Price + ", purchase_Date=" + purchase_Date + "]";
	}


	
}
