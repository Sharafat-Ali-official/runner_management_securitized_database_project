-- reset everything to default
reset role;
reset app.current_runner_id;

-- ensure runners exist
insert into runner_schema.runners (id, name, email, max_run)
values (1, 'final test runner', 'final@test.com', 10)
on conflict (id) do nothing;

-- switch to the app role
set role runner_app_role;
set app.current_runner_id = '1';

-- 1. this will FAIL (proves we blocked direct table access)
insert into runner_schema.laundary (runner_id, peice_count, cost_per_peice) values (1, 1, 1);

-- 2. this will WORK (proves the vending machine bypasses the lock)
select runner_schema.add_laundry_entry(1, 3, 2);

-- 3. this will WORK (proves RLS filters data)
select * from runner_schema.laundary;

-- 4. reset back to admin
reset role;
reset app.current_runner_id;