
--insert user
insert into userinfo(userinfo_id,userinfo_password,userinfo_name,userinfo_email) values('sejun1','0000','임세준1','itcha1@naver.com');
insert into userinfo(userinfo_id,userinfo_password,userinfo_name,userinfo_email) values('sejun2','0000','임세준2','itcha2@naver.com');

<<<<<<< HEAD

=======

>>>>>>> branch 'master' of https://github.com/2025-01-JAVA-DEVELOPER-159/web-project-team1-itcha.git
/**********************movie insert************************/

insert into movie(movie_no, movie_title,movie_content,movie_detail,movie_genre,movie_runningtime,movie_price,movie_img) 
<<<<<<< HEAD
values(movie_movie_no_SEQ.nextval, '영화제목1','영화내용1','김배우', '액션', 100, 8000, 'poster1.png');

--insert movie
insert into movie(movie_movie_no_SEQ.nextval,'리틀 포레스트','뜻대로 되지 않는 지난한 일상을 잠시 멈추고 고향으로 돌아온 혜원. 오랜 친구인 재하와 은숙과 함께 직접 키운 농작물로 한 끼 한 끼를 만들어 먹으며 특별한 사계절을 보낸다.','감독 : 임순례 출연 : 김태리, 류준열, 문소리, 진기주, 전국향, 장재희, 박원상, 정준원, 강혜은, 강민지, 김현지','드라마','103',9000,'LittleForest.png');
=======
values(movie_movie_no_SEQ.nextval, '영화제목1','영화내용1','김배우', '액션', 100, 8000, 'poster1.png');
=======

--insert review
insert into review(review_no,review_content,review_rating,userinfo_id,movie_no) values(review_review_no_SEQ.nextval,'재밌어요 강추',4.5,'sejun1',1);

commit;

>>>>>>> branch 'master' of https://github.com/2025-01-JAVA-DEVELOPER-159/web-project-team1-itcha.git
