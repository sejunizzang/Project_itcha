--movie update
update movie
set movie_title = '수정제목1',
    movie_content = '수정내용1',
    movie_detail = '나배우',
    movie_genre = '로맨스',
    movie_runningtime = 110,
    movie_price = 9500
where movie_no = 2;

--movie select
select * from movie where movie_no = 1;

--movie select all
select * from movie;

--movie delete
delete from movie where movie_no = 2;

--movie select(제목)
select * from movie where movie_title like '%영화%';

--movie select(장르)
select * from movie where movie_genre like '%액션%';
