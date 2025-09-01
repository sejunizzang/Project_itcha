/**********************USERINFO************************/
--userinfo update 
update  userinfo
set userinfo_password='1111',userinfo_name='임세준3',userinfo_email='itcha3@naver.com' 
where userinfo_id='sejun1';

--userinfo delete
delete userinfo where userinfo_id='sejun1';

--userinfo select 
select userinfo_id,userinfo_password,userinfo_name,userinfo_email from userinfo where userinfo_id='sejun2';

--select all
select userinfo_id,userinfo_password,userinfo_name,userinfo_email from userinfo;

--select count by userinfo_id
select count(*) cnt from userinfo where userinfo_id='sejun1'; 

/**********************MOVIE************************/
--movie update
update movie
set movie_title = '수정제목1',
    movie_content = '수정내용1',
    movie_detail = '나배우',
    
    movie_genre = '로맨스',
    movie_runningtime = 110,
    movie_price = 9500
where movie_no = 2;

--movie select
select * from movie where movie_no = 1;

--movie select all
select * from movie;

--movie delete
delete from movie where movie_no = 2;

/**********************REVIEW************************/
--review update (리뷰작성)
update review set review_content = '리뷰 테스트', review_rating = 4.4 where review_no = 1;

--review delete (리뷰 삭제)
delete from review where review_no = 2;

--review select all (리뷰 전체 보기) 
select review_no, review_content, review_rating, userinfo_id, movie_no from review;

--review select by userinfo_id (유저 1명의 작성한 리뷰 전체보기)
select review_no, review_content, review_rating, movie_no from review where userinfo_id = 'sejun1';

--review select by movie_no (영화에 작성된 리뷰 전체보기)
select review_no, review_content, review_rating, movie_no from review where movie_no = 1;

--유저id와 영화제목까지 함께 출력
SELECT 
    r.review_no,
    r.review_content,
    r.review_rating,
    u.userinfo_id,
    m.movie_title
FROM review r
JOIN userinfo u ON r.userinfo_id = u.userinfo_id
JOIN movie m ON r.movie_no = m.movie_no;

/***************************ADMIN***************************/
--admin find admin by Id
select * from admin where admin_id = 'admin1'';
