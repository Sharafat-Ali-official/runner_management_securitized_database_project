
set search_path to runner_schema;


-- it is to secure the emails of runners from the developers during debugging and testing purpose, so that they cannot see the emails of runners in the database

create View dev_runner_view as
select id,name,max_run,created_at from runners;

-- grantiing the selection permission to developer from the created view
GRANT select on dev_runner_view to runner_dev_role;

--  
--testing the created view.


select * from dev_runner_view;

-- Pretend to be the Developer Role
-- SET ROLE runner_dev_role;

-- -- Try to see the original table (THIS SHOULD FAIL!)
-- SELECT * FROM runner_schema.runners;

-- -- Now try to see the View (THIS SHOULD WORK!)
-- SELECT * FROM runner_schema.v_developer_runners;

-- -- Reset back to admin (postgres)
-- RESET ROLE;

