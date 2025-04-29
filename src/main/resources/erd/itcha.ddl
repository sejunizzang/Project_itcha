DROP TABLE purchase CASCADE CONSTRAINTS;
DROP TABLE review CASCADE CONSTRAINTS;
DROP TABLE admin CASCADE CONSTRAINTS;
DROP TABLE bookmark CASCADE CONSTRAINTS;
DROP TABLE movie CASCADE CONSTRAINTS;
DROP TABLE userinfo CASCADE CONSTRAINTS;

CREATE TABLE userinfo(
		userinfo_id                   		VARCHAR2(50)		 NOT NULL,
		userinfo_password             		VARCHAR2(50)		 NOT NULL,
		userinfo_name                 		VARCHAR2(50)		 NOT NULL,
		userinfo_email                		VARCHAR2(50)		 NOT NULL
);


CREATE TABLE movie(
		movie_no                      		INTEGER		 NOT NULL,
		movie_title                   		VARCHAR2(100)		 NOT NULL,
		movie_content                 		VARCHAR2(2048)		 NULL ,
		movie_detail                  		VARCHAR2(250)		 NULL ,
		movie_genre                   		VARCHAR2(50)		 NOT NULL,
		movie_runningtime             		INTEGER		 NOT NULL,
		movie_price                   		INTEGER		 NOT NULL,
		movie_img                     		VARCHAR2(200)		 NOT NULL
);


CREATE TABLE bookmark(
		bookmark_no                   		INTEGER		 NOT NULL,
		userinfo_id                   		VARCHAR2(50)		 NOT NULL,
		movie_no                      		INTEGER		 NOT NULL
);


CREATE TABLE admin(
		admin_id                      		VARCHAR2(50)		 NOT NULL,
		admin_password                		VARCHAR2(50)		 NOT NULL
);


CREATE TABLE review(
		review_no                     		INTEGER		 NOT NULL,
		review_content                		VARCHAR2(2048)		 NULL ,
		review_rating                 		NUMBER(2,1)		 NOT NULL,
		userinfo_id                   		VARCHAR2(50)		 NOT NULL,
		movie_no                      		INTEGER		 NOT NULL
);


CREATE TABLE purchase(
		purchase_no                   		INTEGER		 NOT NULL,
		userinfo_id                   		VARCHAR2(50)		 NULL ,
		movie_no                      		INTEGER		 NOT NULL,
		movie_price                   		INTEGER		 NOT NULL,
		purchase_date                 		DATE		 DEFAULT sysdate		 NOT NULL
);

DROP SEQUENCE review_review_no_SEQ;
CREATE SEQUENCE review_review_no_SEQ NOMAXVALUE NOCACHE NOORDER NOCYCLE;

DROP SEQUENCE movie_movie_no_SEQ;
CREATE SEQUENCE movie_movie_no_SEQ NOMAXVALUE NOCACHE NOORDER NOCYCLE;

DROP SEQUENCE purchase_purchase_no_SEQ;
CREATE SEQUENCE purchase_purchase_no_SEQ NOMAXVALUE NOCACHE NOORDER NOCYCLE;

DROP SEQUENCE bookmark_bookmark_no_SEQ;
CREATE SEQUENCE bookmark_bookmark_no_SEQ NOMAXVALUE NOCACHE NOORDER NOCYCLE;

ALTER TABLE userinfo ADD CONSTRAINT IDX_userinfo_PK PRIMARY KEY (userinfo_id);

ALTER TABLE movie ADD CONSTRAINT IDX_movie_PK PRIMARY KEY (movie_no);

ALTER TABLE bookmark ADD CONSTRAINT IDX_bookmark_PK PRIMARY KEY (bookmark_no);
ALTER TABLE bookmark ADD CONSTRAINT IDX_bookmark_FK0 FOREIGN KEY (movie_no) REFERENCES movie (movie_no);
ALTER TABLE bookmark ADD CONSTRAINT IDX_bookmark_FK1 FOREIGN KEY (userinfo_id) REFERENCES userinfo (userinfo_id);

ALTER TABLE admin ADD CONSTRAINT IDX_admin_PK PRIMARY KEY (admin_id);

ALTER TABLE review ADD CONSTRAINT IDX_review_PK PRIMARY KEY (review_no);
ALTER TABLE review ADD CONSTRAINT IDX_review_FK0 FOREIGN KEY (userinfo_id) REFERENCES userinfo (userinfo_id);
ALTER TABLE review ADD CONSTRAINT IDX_review_FK1 FOREIGN KEY (movie_no) REFERENCES movie (movie_no);

ALTER TABLE purchase ADD CONSTRAINT IDX_purchase_PK PRIMARY KEY (purchase_no);
ALTER TABLE purchase ADD CONSTRAINT IDX_purchase_FK0 FOREIGN KEY (userinfo_id) REFERENCES userinfo (userinfo_id);
ALTER TABLE purchase ADD CONSTRAINT IDX_purchase_FK1 FOREIGN KEY (movie_no) REFERENCES movie (movie_no);

