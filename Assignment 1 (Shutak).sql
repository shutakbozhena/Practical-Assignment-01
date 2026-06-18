DROP TABLE IF EXISTS payments, schedule, workouts, members, trainers CASCADE;

create table trainers (
  trainer_id integer primary key,
  trainer_name varchar(100),
  specialization varchar(50));

create table members (
  member_id integer primary key,
  member_name varchar(100),
  phone varchar(20),
  membership_type varchar(20));

create table workouts (
  workout_id   integer primary key,
  workout_name varchar(50),
  difficulty varchar(20),
  trainer_id integer references trainers(trainer_id));

create table schedule (
  schedule_id integer primary key,
  workout_id integer references workouts(workout_id),
  member_id integer references members(member_id),
  class_date date);

create table payments (
  payment_id   integer primary key,
  member_id integer references members(member_id),
  amount numeric(10,2),
  payment_date date);



insert into trainers (trainer_id, trainer_name, specialization) values
  (1, 'Ratchapong Mutlu', 'Strength Training'),
  (2, 'Marichka Qiu', 'Boxing'),
  (3, 'Yaroslav Metwally', 'Spinning'),
  (4, 'Maya Hadrami', 'Cardio'),
  (5, 'Abla Madelon', 'CrossFit'),
  (6, 'Riad Wilson', 'Mobility'),
  (7, 'Nadine Bhandary', 'Spinning'),
  (8, 'Júnior Hou', 'Spinning'),
  (9, 'Blanca Alave', 'Boxing'),
  (10, 'Leana Vejzagić', 'Yoga'),
  (11, 'Aya Moloi', 'HIIT'),
  (12, 'Ramadan Athif', 'Stretching'),
  (13, 'Roxana Al-Hamdani', 'Yoga'),
  (14, 'Nestor Al Khalifa', 'Stretching'),
  (15, 'Yazid Oyunjargal', 'Strength Training'),
  (16, 'Vera Zvi', 'Yoga'),
  (17, 'Latifa Halder', 'Mobility'),
  (18, 'Sónia Bin Mahfouz', 'Spinning'),
  (19, 'Ramon Suma', 'Stretching'),
  (20, 'Martín McDonald', 'CrossFit'),
  (21, 'Simon Simmons', 'Functional Training'),
  (22, 'Petra Amanuel', 'Strength Training'),
  (23, 'Lois Cooper', 'Yoga'),
  (24, 'Elias Pither', 'Pilates'),
  (25, 'Sung-chol Sedláček', 'Spinning'),
  (26, 'Adam Mudiwa', 'HIIT'),
  (27, 'Behnam Zaid', 'CrossFit'),
  (28, 'Osman Foster', 'Cardio'),
  (29, 'Pavithra Massangaie', 'HIIT'),
  (30, 'Romane Vesel', 'Pilates');

insert into workouts (workout_id, workout_name, difficulty, trainer_id) values
  (1, 'Pilates', 'Intermediate', 30),
  (2, 'Yoga', 'Intermediate', 6),
  (3, 'CrossFit', 'Advanced', 10),
  (4, 'Stretching', 'Beginner', 12),
  (5, 'Functional Training', 'Beginner', 12),
  (6, 'HIIT', 'Beginner', 23),
  (7, 'Cardio', 'Beginner', 10),
  (8, 'Strength Training', 'Beginner', 13),
  (9, 'Spinning', 'Advanced', 8),
  (10, 'Boxing', 'Intermediate', 5),
  (11, 'Zumba', 'Beginner', 29),
  (12, 'Power Yoga', 'Beginner', 11),
  (13, 'Core Blast', 'Intermediate', 2),
  (14, 'Bootcamp', 'Advanced', 23),
  (15, 'TRX', 'Intermediate', 13),
  (16, 'Kettlebell', 'Advanced', 21),
  (17, 'Aqua Aerobics', 'Intermediate', 26),
  (18, 'Barre', 'Beginner', 7),
  (19, 'Mobility Flow', 'Beginner', 15),
  (20, 'Endurance Run', 'Intermediate', 11);


select *
from workouts;

INSERT INTO members (member_id, member_name, phone, membership_type)
SELECT
id,
'Member ' || id,
'+380' || LPAD((100000000 + id)::text, 9, '0'),
CASE
WHEN random() < 0.4 THEN 'Premium'
ELSE 'Standard'
END
FROM generate_series(1,500) id;

select * from payments;

INSERT INTO schedule (schedule_id, workout_id, member_id, class_date)
SELECT
id,
floor(random() * 20 + 1)::int,
floor(random() * 500 + 1)::int,
DATE '2025-01-01' + floor(random() * 730)::int
FROM generate_series(1,5000) id;


INSERT INTO payments (payment_id, member_id, amount, payment_date)
SELECT
id,
floor(random() * 500 + 1)::int,
round((500 + random() * 2500)::numeric, 2),
DATE '2025-01-01' + floor(random() * 730)::int
FROM generate_series(1,2000) id;


-- дані згенерував Fabricate і ChatGPT --




with workout_stats as (
    select 
	w.workout_name,
	t.trainer_name,
	count(s.member_id) as member_number,
	sum(p.amount) AS total_payments
from schedule s
join workouts w
    on s.workout_id = w.workout_id
join members m
	on s.member_id = m.member_id
join trainers t
    on w.trainer_id = t.trainer_id
join payments p
	on p.member_id = m.member_id
	where m.membership_type = 'Premium'
group by w.workout_name, t.trainer_name)

select *
from workout_stats
order by total_payments desc;


select
    'Premium' as membership_type,
    count(*) as members_count
from members
where membership_type = 'Premium'

union all

select
    'Standard' as membership_type,
    count(*) as members_count
from members
where membership_type = 'Standard';

