




--insert user
insert into userinfo(userinfo_id,userinfo_password,userinfo_name,userinfo_email) values('sejun1','0000','임세준1','itcha1@naver.com');
insert into userinfo(userinfo_id,userinfo_password,userinfo_name,userinfo_email) values('sejun2','0000','임세준2','itcha2@naver.com');

--update user
update  userinfo
set userinfo_password='1111',userinfo_name='임세준3',userinfo_email='itcha3@naver.com' 
where userinfo_id='sejun1';
--pk delete
--delete userinfo where userinfo_id='sejun1';

--select pk
--select userinfo_id,userinfo_password,userinfo_name,userinfo_email from userinfo where userinfo_id='sejun2';

--select all
select userinfo_id,userinfo_password,userinfo_name,userinfo_email from userinfo;

--select count by userid
select count(*) cnt from userinfo where userinfo_id='sejun1'; 

commit;