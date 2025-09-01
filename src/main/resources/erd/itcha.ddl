DROP TABLE purchase CASCADE CONSTRAINTS;
DROP TABLE review CASCADE CONSTRAINTS;
DROP TABLE admin CASCADE CONSTRAINTS;
DROP TABLE bookmark CASCADE CONSTRAINTS;
DROP TABLE movie CASCADE CONSTRAINTS;
DROP TABLE userinfo CASCADE CONSTRAINTS;

/**********************************/
/* Table Name: userinfo */
/**********************************/
CREATE TABLE userinfo(
		userinfo_id                   		VARCHAR2(50)		 NOT NULL,
		userinfo_password             		VARCHAR2(50)		 NOT NULL,
		userinfo_name                 		VARCHAR2(50)		 NOT NULL,
		userinfo_email                		VARCHAR2(50)		 NOT NULL,
		profile_image                  		VARCHAR2(255)		 NULL 
);

COMMENT ON TABLE userinfo is 'userinfo';
COMMENT ON COLUMN userinfo.userinfo_id is 'userinfo_id';
COMMENT ON COLUMN userinfo.userinfo_password is 'userinfo_password';
COMMENT ON COLUMN userinfo.userinfo_name is 'userinfo_name';
COMMENT ON COLUMN userinfo.userinfo_email is 'userinfo_email';
COMMENT ON COLUMN userinfo.profile_image is 'profile_image';


/**********************************/
/* Table Name: movie */
/**********************************/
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

COMMENT ON TABLE movie is 'movie';
COMMENT ON COLUMN movie.movie_no is 'movie_no';
COMMENT ON COLUMN movie.movie_title is 'movie_title';
COMMENT ON COLUMN movie.movie_content is 'movie_content';
COMMENT ON COLUMN movie.movie_detail is 'movie_detail';
COMMENT ON COLUMN movie.movie_genre is 'movie_genre';
COMMENT ON COLUMN movie.movie_runningtime is 'movie_runningtime';
COMMENT ON COLUMN movie.movie_price is 'movie_price';
COMMENT ON COLUMN movie.movie_img is 'movie_img';


/**********************************/
/* Table Name: bookmark */
/**********************************/
CREATE TABLE bookmark(
		bookmark_no                   		INTEGER		 NOT NULL,
		userinfo_id                   		VARCHAR2(50)		 NOT NULL,
		movie_no                      		INTEGER		 NOT NULL
);

COMMENT ON TABLE bookmark is 'bookmark';
COMMENT ON COLUMN bookmark.bookmark_no is 'bookmark_no';
COMMENT ON COLUMN bookmark.userinfo_id is 'userinfo_id';
COMMENT ON COLUMN bookmark.movie_no is 'movie_no';


/**********************************/
/* Table Name: admin */
/**********************************/
CREATE TABLE admin(
		admin_id                      		VARCHAR2(50)		 NOT NULL,
		admin_password                		VARCHAR2(50)		 NOT NULL
);

COMMENT ON TABLE admin is 'admin';
COMMENT ON COLUMN admin.admin_id is 'admin_id';
COMMENT ON COLUMN admin.admin_password is 'admin_password';


/**********************************/
/* Table Name: review */
/**********************************/
CREATE TABLE review(
		review_no                     		INTEGER		 NOT NULL,
		review_content                		VARCHAR2(2048)		 NULL ,
		review_rating                 		NUMBER(2,1)		 NOT NULL,
		userinfo_id                   		VARCHAR2(50)		 NOT NULL,
		movie_no                      		INTEGER		 NOT NULL
);

COMMENT ON TABLE review is 'review';
COMMENT ON COLUMN review.review_no is 'review_no';
COMMENT ON COLUMN review.review_content is 'review_content';
COMMENT ON COLUMN review.review_rating is 'review_rating';
COMMENT ON COLUMN review.userinfo_id is 'userinfo_id';
COMMENT ON COLUMN review.movie_no is 'movie_no';


/**********************************/
/* Table Name: purchase */
/**********************************/
CREATE TABLE purchase(
		purchase_no                   		INTEGER		 NOT NULL,
		userinfo_id                   		VARCHAR2(50)		 NULL ,
		movie_no                      		INTEGER		 NOT NULL,
		movie_price                   		INTEGER		 NOT NULL,
		purchase_date                 		DATE		 DEFAULT sysdate		 NOT NULL
);

COMMENT ON TABLE purchase is 'purchase';
COMMENT ON COLUMN purchase.purchase_no is 'purchase_no';
COMMENT ON COLUMN purchase.userinfo_id is 'userinfo_id';
COMMENT ON COLUMN purchase.movie_no is 'movie_no';
COMMENT ON COLUMN purchase.movie_price is 'movie_price';
COMMENT ON COLUMN purchase.purchase_date is 'purchase_date';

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
ALTER TABLE movie ADD isSlider CHAR(1) DEFAULT 'N';

ALTER TABLE bookmark ADD CONSTRAINT IDX_bookmark_PK PRIMARY KEY (bookmark_no);
ALTER TABLE bookmark ADD CONSTRAINT IDX_bookmark_FK0 FOREIGN KEY (movie_no) REFERENCES movie (movie_no);
ALTER TABLE bookmark ADD CONSTRAINT IDX_bookmark_FK1 FOREIGN KEY (userinfo_id) REFERENCES userinfo (userinfo_id);

ALTER TABLE admin ADD CONSTRAINT IDX_admin_PK PRIMARY KEY (admin_id);

ALTER TABLE review ADD CONSTRAINT IDX_review_PK PRIMARY KEY (review_no);
ALTER TABLE review ADD CONSTRAINT IDX_review_FK0 FOREIGN KEY (userinfo_id) REFERENCES userinfo (userinfo_id);
ALTER TABLE review ADD CONSTRAINT IDX_review_FK1 FOREIGN KEY (movie_no) REFERENCES movie (movie_no);
ALTER TABLE review ADD CONSTRAINT uniq_user_movie UNIQUE (userinfo_id, movie_no);

ALTER TABLE purchase ADD CONSTRAINT IDX_purchase_PK PRIMARY KEY (purchase_no);
ALTER TABLE purchase ADD CONSTRAINT IDX_purchase_FK0 FOREIGN KEY (userinfo_id) REFERENCES userinfo (userinfo_id);
ALTER TABLE purchase ADD CONSTRAINT IDX_purchase_FK1 FOREIGN KEY (movie_no) REFERENCES movie (movie_no);

