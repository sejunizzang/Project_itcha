DROP TABLE review CASCADE CONSTRAINTS;
DROP TABLE admin CASCADE CONSTRAINTS;
DROP TABLE bookmark CASCADE CONSTRAINTS;
DROP TABLE movie CASCADE CONSTRAINTS;
DROP TABLE user CASCADE CONSTRAINTS;

/**********************************/
/* Table Name: user */
/**********************************/
DROP TABLE USER CASCADE CONSTRAINTS;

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


/**********************************/
/* Table Name: movie */
/**********************************/
CREATE TABLE movie(
		movie_no                      		INTEGER(10)		 NOT NULL,
		movie_title                   		VARCHAR2(100)		 NOT NULL,
		movie_content                 		VARCHAR2(2048)		 NULL ,
		movie_detail                  		VARCHAR2(50)		 NULL ,
		movie_genre                   		VARCHAR2(50)		 NOT NULL,
		movie_runningtime             		INTEGER(20)		 NOT NULL,
		movie_price                   		INTEGER(50)		 NOT NULL,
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
		bookmark_no                   		INTEGER(10)		 NOT NULL,
		user_id                       		VARCHAR2(50)		 NOT NULL,
		movie_no                      		INTEGER(10)		 NOT NULL
);

COMMENT ON TABLE bookmark is 'bookmark';
COMMENT ON COLUMN bookmark.bookmark_no is 'bookmark_no';
COMMENT ON COLUMN bookmark.user_id is 'user_id';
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
		review_no                     		INTEGER(10)		 NOT NULL,
		review_content                		VARCHAR2(2048)		 NULL ,
		review_rating                 		NUMBER(50)		 NOT NULL,
		user_id                       		VARCHAR2(50)		 NOT NULL
);

COMMENT ON TABLE review is 'review';
COMMENT ON COLUMN review.review_no is 'review_no';
COMMENT ON COLUMN review.review_content is 'review_content';
COMMENT ON COLUMN review.review_rating is 'review_rating';
COMMENT ON COLUMN review.user_id is 'user_id';



ALTER TABLE user ADD CONSTRAINT IDX_user_PK PRIMARY KEY (user_id);

ALTER TABLE movie ADD CONSTRAINT IDX_movie_PK PRIMARY KEY (movie_no);

ALTER TABLE bookmark ADD CONSTRAINT IDX_bookmark_PK PRIMARY KEY (bookmark_no);
ALTER TABLE bookmark ADD CONSTRAINT IDX_bookmark_FK0 FOREIGN KEY (movie_no) REFERENCES movie (movie_no);
ALTER TABLE bookmark ADD CONSTRAINT IDX_bookmark_FK1 FOREIGN KEY (user_id) REFERENCES user (user_id);

ALTER TABLE admin ADD CONSTRAINT IDX_admin_PK PRIMARY KEY (admin_id);

ALTER TABLE review ADD CONSTRAINT IDX_review_PK PRIMARY KEY (review_no);
ALTER TABLE review ADD CONSTRAINT IDX_review_FK0 FOREIGN KEY (user_id) REFERENCES user (user_id);

