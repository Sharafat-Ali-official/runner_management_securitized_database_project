-- audit table 

set search_path to runner_schema;
create table if not exists audit_log(
    id serial primary key,
    table_name text not null,
    action text not null check(action in ('insert','update','delete')),
    old_data jsonb,
    new_data jsonb,
    change_at timestamp default current_timestamp,
    change_by text not null default current_user
);

create or replace function audit_trigger_function()
returns trigger 
as $$
begin
if tg_op='insert' then
    insert into audit_log(table_name, action, new_data,change_by)
    values(tg_table_name,'insert',to_jsonb(new),current_user);
    return new;   
elsif tg_op='update' THEN
    insert into audit_log(table_name, action, old_data, new_data ,change_by)
    values(tg_table_name,'update',to_jsonb(old),to_jsonb(new), current_user);
    return new;
elsif tg_op= 'delete' THEN
    insert into audit_log(tablename,action, old_data,change_by)
    values(tg_table_name,'delete',to_jsonb(old),current_user);
    return old;
end if;
    return null;
end 
$$
language PLPGSQL;

create Trigger runner_trgr
after insert or update or delete on runners
for each row execute FUNCTION audit_trigger_function();

create trigger diet_trgr
after insert or delete or update on daily_diet
for each row execute FUNCTION audit_trigger_function();

-- rest of the table cannot use triggering because data is for daily use not crucial for audit purpose.


-- below two lines are for testing purpose only, we can write these queries separate because if we run them the all the code will also run so gives audit_log also exists



insert into runners(name,email,max_run) values('John Doe','john.doe@example.com',10.5);

select * from audit_log;

