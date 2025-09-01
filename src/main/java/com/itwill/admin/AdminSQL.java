package com.itwill.admin;

public class AdminSQL {
	public final static String ADMIN_INSERT = "insert into admin values (?, ?)";
	public final static String ADMIN_FIND_ADMIN_BY_ID = "select * from admin where admin_id = ?";
}
