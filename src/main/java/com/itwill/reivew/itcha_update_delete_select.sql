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

--review update
UPDATE review
SET review_content = '추천이요!', review_rating = 4.2
WHERE review_no = 1;

--review delete


--reivew select

--select all

--select count by movie_no

--select count by 