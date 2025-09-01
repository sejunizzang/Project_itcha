/**********************USERINFO************************/
--insert user
insert into userinfo(userinfo_id,userinfo_password,userinfo_name,userinfo_email) values('sejun1','0000','임세준1','itcha1@naver.com');
insert into userinfo(userinfo_id,userinfo_password,userinfo_name,userinfo_email) values('sejun2','0000','임세준2','itcha2@naver.com');

/**********************MOVIE************************/
insert into movie(movie_no, movie_title,movie_content,movie_detail,movie_genre,movie_runningtime,movie_price,movie_img) 
values(movie_movie_no_SEQ.nextval, '영화제목1','영화내용1','김배우', '액션', 200, 8000, 'LittleForest.png');
insert into movie(movie_no, movie_title,movie_content,movie_detail,movie_genre,movie_runningtime,movie_price,movie_img) 
values(movie_movie_no_SEQ.nextval, '영화제목2','영화내용2','이배우', '드라마', 120, 7000, 'LittleForest.png');

/**********************REVIEW************************/
insert into review(review_no,review_content,review_rating,userinfo_id,movie_no) values(review_review_no_SEQ.nextval,'리뷰insertSQL',4.0,'sejun1',1);
insert into review(review_no,review_content,review_rating,userinfo_id,movie_no) values(review_review_no_SEQ.nextval,'리뷰insertSQL',4.0,'sejun1',2);
insert into review(review_no,review_content,review_rating,userinfo_id,movie_no) values(review_review_no_SEQ.nextval,'리뷰insertSQL',4.0,'sejun2',1);
insert into review(review_no,review_content,review_rating,userinfo_id,movie_no) values(review_review_no_SEQ.nextval,'리뷰insertSQL',4.0,'sejun2',2);

--review 버전입니다