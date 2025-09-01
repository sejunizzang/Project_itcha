package com.itwill.movie;

public class MovieSQL {
    public static final String INSERT_MOVIE = "insert into movie (movie_no, movie_title, movie_content, movie_detail, movie_genre, movie_runningtime, movie_price, movie_img) values (movie_movie_no_SEQ.nextval, ?, ?, ?, ?, ?, ?, ?)";
    public static final String SELECT_MOVIE_BY_NO = "select * from movie where movie_no = ?";
    public static final String SELECT_ALL_MOVIES = "select * from movie";
    public static final String UPDATE_MOVIE = "update movie SET movie_title = ?, movie_content = ?, movie_detail = ?, movie_genre = ?, movie_runningtime = ?, movie_price = ?, movie_img = ? where movie_no = ?";
    public static final String DELETE_MOVIE = "delete from movie where movie_no = ?";
    public static final String SELECT_MOVIE_BY_TITLE = "select * from movie where movie_title like ?";
    public static final String SELECT_MOVIE_BY_GENRE = "select * from movie where movie_genre like ?";
    public static final String SELECT_MOVIE_BY_TITLE_OR_GENRE = "select * from movie where movie_title like ? or movie_genre like ?";
}
