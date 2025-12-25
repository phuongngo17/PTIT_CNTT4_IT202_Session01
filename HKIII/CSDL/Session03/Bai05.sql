create database bai_05;
use bai_05;

create table Score(
	student_id int,
    subject_id int,
    mid_score float check(mid_score >= 0 and mid_score <=10),
    final_score float check(final_score >= 0 and final_score <=10),
    primary key (student_id, subject_id)
);
insert into Score (student_id, subject_id, mid_score, final_score) values
(1, 1, 7.5, 8.0),
(2, 2, 6.0, 7.0);

update Score
set final_score = 9.0
where student_id = 1 and subject_id = 1;

select * from Score;
select * from Score
where final_score >= 8;
