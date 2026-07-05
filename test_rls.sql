SET app.current_runner_id = '1';

INSERT INTO runner_schema.daily_diet (runner_id, record_date, breakfast, total_calories, day_billing)
VALUES (1, CURRENT_DATE, TRUE, 2200, 15.50);

INSERT INTO runner_schema.laundary (runner_id, peice_count, cost_per_peice)
VALUES (1, 5, 2.50);

SELECT * FROM runner_schema.daily_diet;
RESET app.current_runner_id;
SET app.current_runner_id = '2';


-- below line 15 and 16 would not wortk because id 2 has not data mean i haven't inserted any data for runner_id 2 in daily_diet table and laundary table so it will return empty result set.
INSERT INTO runner_schema.daily_diet (runner_id, record_date, breakfast, total_calories, day_billing)
VALUES (2, CURRENT_DATE, FALSE, 1800, 12.00);

SELECT * FROM runner_schema.daily_diet;

UPDATE runner_schema.daily_diet 
SET breakfast= TRUE 
WHERE runner_id = 1;

select * from runner_schema.daily_diet;
RESET app.current_runner_id;