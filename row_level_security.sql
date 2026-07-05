
set search_path to runner_schema;

ALTER TABLE runners enable row level security;
alter table daily_diet enable row level security;
alter table store_gear enable row level security;
alter table laundary enable row level security;



    create policy runner_policy on runners
        for ALL to runner_app_role
        using(id=current_setting('app.current_runner_id')::integer)
        with check(id=current_setting('app.current_runner_id')::integer );


    create policy runner_diet on daily_diet
        for all to runner_app_role
        using(runner_id=current_setting('app.current_runner_id')::integer)
        with check(runner_id=current_setting('app.current_runner_id')::integer );

    CREATE POLICY runner_laundary ON laundary
        FOR ALL
        TO runner_app_role
        USING (runner_id = current_setting('app.current_runner_id')::INTEGER)
        WITH CHECK (runner_id = current_setting('app.current_runner_id')::INTEGER);


    CREATE POLICY runner_store ON store_gear
        FOR ALL
        TO runner_app_role
        USING (runner_id = current_setting('app.current_runner_id')::INTEGER)
        WITH CHECK (runner_id = current_setting('app.current_runner_id')::INTEGER);


GRANT SELECT, INSERT, UPDATE, DELETE ON runners TO runner_app_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON daily_diet TO runner_app_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON laundary TO runner_app_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON store_gear TO runner_app_role;

grant usage on schema runner_schema to runner_app_role;


-- give permission to user use the sequence using nextval() fucntion to insert neww record by giving the new id serial.
grant usage on all sequences in schema runner_schema to runner_app_role;

select 'RLS is enabled for runners table' as message;

-- it can be like this :-

-- select "RLS is enabled for runners table" as status;
