create SCHEMA if not exists runner_schema;

set search_path to runner_schema;

create table if not exists runners(
    id serial primary key,
    name VARCHAR(50) not null,
    email varchar(50) UNIQUE not null,
    max_run decimal(5,2),
    created_at timestamp default current_timestamp
);

create table if not exists store_gear(
    id serial primary key,
    runner_id INTEGER REFERENCES runners(id) on delete cascade,
    item_name varchar(50) not null,
    size varchar(10) ,
    purchase_price decimal(5,2),
    puchase_date date default CURRENT_DATE
);

create table if not exists daily_diet(
    id serial primary key,
    runner_id INTEGER REFERENCES runners(id) on delete cascade,
    record_date date default current_date,
    breakfast boolean default false,
    lunch boolean default false,
    dinner boolean default false,
    total_calories decimal(10,2),
    day_billing decimal(10,2)
);


create table IF NOT EXISTS laundary(
    id serial primary key,
    runner_id INTEGER REFERENCES runners(id) on delete cascade,
    record_date date default current_date,
    peice_count integer not null default 0,
    cost_per_peice integer not null default 0,
    billing DECIMAL(5,2) generated always as (peice_count * cost_per_peice) stored
);

--for security purpose
revoke all PRIVILEGES on all tables in schema runner_schema from public;

select table_name from information_schema.tables where table_schema = 'runner_schema';


SELECT * FROM runners;