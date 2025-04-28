DROP TABLE purchase CASCADE CONSTRAINTS;
DROP TABLE review CASCADE CONSTRAINTS;
DROP TABLE admin CASCADE CONSTRAINTS;
DROP TABLE bookmark CASCADE CONSTRAINTS;
DROP TABLE movie CASCADE CONSTRAINTS;
DROP TABLE userinfo CASCADE CONSTRAINTS;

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
		userinfo_id                   		VARCHAR2(50)		 NOT NULL,
		movie_no                      		INTEGER		 NOT NULL,
  FOREIGN KEY (movie_no) REFERENCES movie (movie_no),
  FOREIGN KEY (userinfo_id) REFERENCES userinfo (userinfo_id)
);


CREATE TABLE admin(
		admin_id                      		VARCHAR2(50)		 NOT NULL		 PRIMARY KEY,
		admin_password                		VARCHAR2(50)		 NOT NULL
);


CREATE TABLE review(
		review_no                     		INTEGER		 NOT NULL		 PRIMARY KEY,
		review_content                		VARCHAR2(2048)		 NULL ,
		review_rating                 		NUMBER(2,1)		 NOT NULL,
		userinfo_id                   		VARCHAR2(50)		 NOT NULL,
  FOREIGN KEY (userinfo_id) REFERENCES userinfo (userinfo_id)
);


CREATE TABLE purchase(
		purchase_no                   		INTEGER		 NOT NULL		 PRIMARY KEY,
		userinfo_id                   		VARCHAR2(50)		 NULL ,
		movie_no                      		INTEGER		 NOT NULL,
		movie_price                   		INTEGER		 NOT NULL,
  FOREIGN KEY (userinfo_id) REFERENCES userinfo (userinfo_id),
  FOREIGN KEY (movie_no) REFERENCES movie (movie_no)
);


