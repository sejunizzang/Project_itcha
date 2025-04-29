--review update (리뷰 수정)
update review set review_content = '리뷰update', review_rating = 4.4 where review_no = 1;

--review delete (리뷰 삭제)
delete from review where review_no = 2;

--review select all (리뷰 전체 보기) 
select review_no, review_content, review_rating, userinfo_id, movie_no from review;

--review select by userinfo_id (유저 1명의 작성한 리뷰 전체보기)
select review_no, review_content, review_rating, movie_no from review where userinfo_id = 'sejun1';

--review select by movie_no (영화에 작성된 유저 리뷰 전체보기)
select review_no, review_content, review_rating, movie_no from review where movie_no = 1;

--join 예시(유저id와 영화제목 join)
SELECT 
    r.review_no,
    r.review_content,
    r.review_rating,
    u.userinfo_id,
    m.movie_title
FROM review r
JOIN userinfo u ON r.userinfo_id = u.userinfo_id
JOIN movie m ON r.movie_no = m.movie_no;