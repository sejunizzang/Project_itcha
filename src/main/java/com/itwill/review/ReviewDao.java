package com.itwill.review;

import java.util.List;

public interface ReviewDao {

	int create(Review review) throws Exception;

	int update(Review review) throws Exception;

	int remove(int reviewNo) throws Exception;
}