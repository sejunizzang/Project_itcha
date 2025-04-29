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

-------------------------------------------------------------------------------------------------------------
--moive select
select * from movie where movie_no = 1;

--movie select all
select * from movie;

--movie update
update movie
set movie_title = '수정제목1',
    movie_content = '수정내용1',
    movie_detail = '나배우',
    movie_genre = '로맨스',
    movie_runningtime = 110,
    movie_price = 9500
where movie_no = 2;

--movie delete
delete from movie where movie_no = 2;

-------------------------------------------------------------------------------------------------------------