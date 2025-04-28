--create table
CREATE TABLE user(
		user_id                       		VARCHAR2(50)		 NOT NULL,
		user_password                 		VARCHAR2(50)		 NOT NULL,
		user_name                     		VARCHAR2(50)		 NOT NULL,
		user_email                    		VARCHAR2(50)		 NOT NULL
);

COMMENT ON TABLE user is 'user';
COMMENT ON COLUMN user.user_id is 'user_id';
COMMENT ON COLUMN user.user_password is 'user_password';
COMMENT ON COLUMN user.user_name is 'user_name';
COMMENT ON COLUMN user.user_email is 'user_email';



ALTER TABLE USERINFO ADD CONSTRAINT IDX_USERINFO_PK PRIMARY KEY (USERID);

--insert user
insert into user(user_id,user_password,user_name,user_email) values('sejun1','0000','임세준1','itcha1@naver.com');
insert into user(user_id,user_password,user_name,user_email) values('sejun2','0000','임세준2','itcha2@naver.com');

--update user
update  user
set password='1111',name='임세준3',email='itcha3@naver.com' 
where userid='sejun1';
--pk delete
--delete user where userid='sejun1';

--select pk
--select userid,password,name,email from user where userid='sejun2';

--select all
select userid,password,name,email from user;

--select count by userid
select count(*) cnt from user where userid='sejun1'; 

commit;