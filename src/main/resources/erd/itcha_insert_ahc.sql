
-- 보고싶어요에 이미 영화 있는지 여부
select count(*) as m_count from bookmark where userifo_id=? and movie_no=?

-- insert bookmark (찜하기에 영화 추가)
insert into bookmark(bookmark_no, userinfo_id, movie_no) values(bookmark_bookmark_no_SEQ.nextval, 'sejun1', 1);
insert into bookmark(bookmark_no, userinfo_id, movie_no) values(bookmark_bookmark_no_SEQ.nextval, 'sejun1', 2);

insert into bookmark(bookmark_no, userinfo_id, movie_no) values(bookmark_bookmark_no_SEQ.nextval, 'sejun2', 1);
insert into bookmark(bookmark_no, userinfo_id, movie_no) values(bookmark_bookmark_no_SEQ.nextval, 'sejun2', 2);


-- select bookmark (회원ID로 전체 보고싶어요 목록 보기)
select b.*, m.* from bookmark b join movie m on b.movie_no = m.movie_no where userinfo_id = 'sejun1';
select b.*, m.* from bookmark b join movie m on b.movie_no = m.movie_no where userinfo_id = 'sejun2';


-- select bookmark (보고싶어요 목록에서 영화 하나 확인하기)
select * from bookmark b join movie m on b.movie_no = m.movie_no where bookmark_no = 1;
select * from bookmark b join movie m on b.movie_no = m.movie_no where bookmark_no = 2;


-- delete bookmark (보고싶어요 목록에서 영화 하나 삭제)
delete from bookmark where userinfo_id = 'sejun1' and movie_no = 1;


-- delete bookmark (회원 한명의 보고싶어요 목록 전체 비우기)
delete from bookmark where userinfo_id = 'sejun2';
