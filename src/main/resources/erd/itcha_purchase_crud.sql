--insert

insert into purchase (purchase_no, userinfo_id, movie_no, movie_price)
values (purchase_purchase_no_SEQ.nextval, 'sejun1', 1, 8000);
insert into purchase (purchase_no, userinfo_id, movie_no, movie_price)
values (purchase_purchase_no_SEQ.nextval, 'sejun2', 2, 7000);

--select all
select * from purchase;
--select by userId
select * from purchase where userinfo_id = 'sejun1';

