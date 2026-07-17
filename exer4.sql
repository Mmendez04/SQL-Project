use sakila;

select * from film;
select count(*) from film;
select count(*) from actor;

select count(*) from film where rating = 'G';

select rating, count(*) from film
group by rating;

select rating language_id, count(*) from film
group by rating, language_id
order by rating, language_id;

select rating, sum(length)/60/24
from film
where rating = 'PG'
group by rating;


select rating, language_id, count(*) from film
group by rating, language_id
order by rating, language_id;

select rating, language_id, sum(length)/60/24
from film
where rating = 'PG'
group by rating;

select rental_duration, count(*) from film
group by rental_duration
order by rental_duration;

-- ---------------------------------------------------
select * from film;

select min(length(title)) from film;

select title from film where length(title) = (select min(length(title)) from film);

select * from film;
select * from language;

select title, name
from film a join language b on a.language_id = b.language_id;

select title,
(select name from language b where b.language_id = a.language_id) language_name,
(),
()
from film a;

select * from film_actor;

select b.first_name, b.last_name, c.title
from film_actor a
join actor b on a.actor_id = b.actor_id
join film c on a.film_id = c.film_id;

select
-- (select first_name from actor b where b.actor_id = a.actor_id) first_name,
(select last_name from actor b where b.actor_id = a.actor_id) last_name,
(select title from film c where c.film_id = a.film_id) title
from film_actor a;

select contact(first_name, '', last_name)from actor;

-- lower, upper, substr


select lower(title) title_in_low_alphabet,
upper(title) title_in_upper_alphabet from film;

select title, upper(lower(substr(title, 2,9))) first_parm, lower(substr(title,3,5)) second_parm,
contact(upper(lower(substr(title, 2,9))), lower(substr(title,3,5))) concat_Result
from film;

select title,
substr(title, 1, instr(title, 'DEVIL')-1)before_devil,
substr(title, instr(title, 'DEVIL'))
from film
where instr(title, 'DEVIL') > 0;

-- -----

-- date

select str_to_date(')
