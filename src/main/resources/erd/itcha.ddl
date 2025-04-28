DROP TABLE purchase CASCADE CONSTRAINTS;
DROP TABLE review CASCADE CONSTRAINTS;
DROP TABLE admin CASCADE CONSTRAINTS;
DROP TABLE bookmark CASCADE CONSTRAINTS;
DROP TABLE movie CASCADE CONSTRAINTS;
DROP TABLE userinfo CASCADE CONSTRAINTS;



/**********************************/
/* Table Name: user */
/**********************************/
DROP TABLE USER CASCADE CONSTRAINTS;

CREATE TABLE user(
		user_id                       		VARCHAR2(50)		 NOT NULL,
		user_password                 		VARCHAR2(50)		 NOT NULL,
		user_name                     		VARCHAR2(50)		 NOT NULL,
		user_email                    		VARCHAR2(50)		 NOT NULL,
        );

CREATE TABLE userinfo(
		userinfo_id                   		VARCHAR2(50)		 NOT NULL		 PRIMARY KEY,
		userinfo_password             		VARCHAR2(50)		 NOT NULL,
		userinfo_name                 		VARCHAR2(50)		 NOT NULL,
		userinfo_email                		VARCHAR2(50)		 NOT NULL

);


CREATE TABLE movie(
		movie_no                      		INTEGER		 NOT NULL		 PRIMARY KEY,
		movie_title                   		VARCHAR2(100)		 NOT NULL,
		movie_content                 		VARCHAR2(2048)		 NULL ,
		movie_detail                  		VARCHAR2(50)		 NULL ,
		movie_genre                   		VARCHAR2(50)		 NOT NULL,
		movie_runningtime             		INTEGER		 NOT NULL,
		movie_price                   		INTEGER		 NOT NULL,
		movie_img                     		VARCHAR2(200)		 NOT NULL
);


CREATE TABLE bookmark(
		bookmark_no                   		INTEGER		 NOT NULL		 PRIMARY KEY,
		user_id                       		VARCHAR2(50)		 NOT NULL,
		movie_no                      		INTEGER		 NOT NULL,
  FOREIGN KEY (movie_no) REFERENCES movie (movie_no)
);


CREATE TABLE admin(
		admin_id                      		VARCHAR2(50)		 NOT NULL		 PRIMARY KEY,
		admin_password                		VARCHAR2(50)		 NOT NULL
);


CREATE TABLE review(
		review_no                     		INTEGER		 NOT NULL		 PRIMARY KEY,
		review_content                		VARCHAR2(2048)		 NULL ,
		review_rating                 		NUMBER(2,1)		 NOT NULL,
		user_id                       		VARCHAR2(50)		 NOT NULL
);


CREATE TABLE purchase(
		purchase_no                   		INTEGER		 NOT NULL		 PRIMARY KEY,
		user_id                       		VARCHAR2(50)		 NULL ,
		movie_no                      		INTEGER		 NOT NULL,
		movie_price                   		INTEGER		 NOT NULL,
  FOREIGN KEY (movie_no) REFERENCES movie (movie_no)
);


