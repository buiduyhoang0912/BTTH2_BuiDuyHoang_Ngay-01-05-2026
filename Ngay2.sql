-- 1
select c.course_name , t.full_name
from courses c
left join teachers t
on t.teacher_id = c.teacher_id;

-- 2
select s.full_name
from students s
where year(date_of_birth) = 2005;

-- 3
select  s.full_name , s.student_id , e.score
from students s
join enrollments e
on s.student_id = e.student_id
join courses c
on c.course_id = e.course_id
where course_name = "Lập trình Web"
order by e.score desc;

-- 4
select s.full_name , c.course_name , t.full_name
from students s
join enrollments e
on s.student_id = e.student_id
join courses c
on c.course_id = e.course_id
join teachers t
on t.teacher_id = c.teacher_id
