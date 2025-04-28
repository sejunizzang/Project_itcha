--review update
update review set review_content = '리뷰 테스트', review_rating = 4.4 where review_no = 1;

--review delete
delete from review where review_no = 2;

--review select all
select review_no, review_content, review_rating, userinfo_id, movie_no from review;

--review select by userinfo_id
select review_no, review_content, review_rating, movie_no from review where userinfo_id = 'sejun1';

--review select by movie_no
select review_no, review_content, review_rating, movie_no from review where movie_no = 1;