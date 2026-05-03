
select *
from student
where date_of_birth > (
    select date_of_birth
    from student
    where student_id = 'st001'
);


select s.full_name, s.student_id, e.grade
from student s
join enrollment e on s.student_id = e.student_id
join course c on e.course_id = c.course_id
where c.course_name = 'english communication'
  and e.grade = (
      select max(e2.grade)
      from enrollment e2
      join course c2 on e2.course_id = c2.course_id
      where c2.course_name = 'english communication'
  );

select s.*
from student s
left join enrollment e on s.student_id = e.student_id
where e.student_id is null;

delete from enrollment
where course_id = (
    select course_id 
    from course 
    where course_name = 'philosophy'
);

delete from course
where course_name = 'philosophy';