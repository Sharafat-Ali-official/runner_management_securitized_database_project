-- insert two runners so foreign keys work

grant insert on runner_schema.runners to runner_app_role;
insert into runner_schema.runners (id, name, email, max_run)
values (1, 'test runner 1', 'runner1@test.com', 10.5)
on conflict (id) do nothing;

insert into runner_schema.runners (id, name, email, max_run)
values (2, 'test runner 2', 'runner2@test.com', 12.0)
on conflict (id) do nothing;

-- test 1: direct insert into laundary (this should fail)
set role runner_app_role;
GRANT USAGE ON SCHEMA runner_schema TO runner_app_role;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA runner_schema TO runner_app_role;
insert into runner_schema.laundary (runner_id, peice_count, cost_per_peice)
values (1, 5, 2);

-- test 2: use the vending machine (this should work)
select runner_schema.add_laundry_entry(1, 5, 2);

-- test 3: try to break with zero pieces
select runner_schema.add_laundry_entry(1, 0, 2);

-- test 4: try to break with non-existent runner
select runner_schema.add_laundry_entry(999, 5, 2);

-- test 5: use the diet vending machine
select runner_schema.add_diet_record(1, true, true, false, 2200, 15.50);

-- test 6: view the results
select * from runner_schema.laundary order by id desc limit 3;
select * from runner_schema.daily_diet order by id desc limit 3;

reset role;