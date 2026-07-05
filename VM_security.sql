revoke insert on runner_schema.laundary from runner_app_role;

create or replace function runner_schema.add_laundry_entry(
    p_runner_id integer,
    p_pieces_count integer,
    p_cost_per_piece decimal(5,2)
)
returns text
language plpgsql
security definer
as $$
declare
    v_total decimal(10,2);
    v_runner_exists boolean;
begin
    select exists (select 1 from runner_schema.runners where id = p_runner_id) into v_runner_exists;
    if not v_runner_exists then
        return 'error: runner id ' || p_runner_id || ' does not exist!';
    end if;
    if p_pieces_count <= 0 then
        return 'error: pieces count must be greater than zero!';
    end if;
    v_total := p_pieces_count * p_cost_per_piece;
    insert into runner_schema.laundry (runner_id, peice_count, cost_per_peice, billing)
    values (p_runner_id, p_pieces_count, p_cost_per_piece, v_total);
    return 'success: laundry entry added! total bill is $' || v_total;
exception
    when others then
        return 'error: ' || sqlerrm;
end;
$$;

grant execute on function runner_schema.add_laundry_entry to runner_app_role;

create or replace function runner_schema.add_diet_record(
    p_runner_id integer,
    p_breakfast boolean,
    p_lunch boolean,
    p_dinner boolean,
    p_calories integer,
    p_billing decimal(10,2)
)
returns text
language plpgsql
security definer
as $$
declare
    v_runner_exists boolean;
begin
    select exists (select 1 from runner_schema.runners where id = p_runner_id) into v_runner_exists;
    if not v_runner_exists then
        return 'error: runner id ' || p_runner_id || ' does not exist!';
    end if;
    if p_calories < 0 then
        return 'error: calories cannot be negative!';
    end if;
    insert into runner_schema.daily_diet (runner_id, breakfast, lunch, dinner, total_calories, day_billing)
    values (p_runner_id, p_breakfast, p_lunch, p_dinner, p_calories, p_billing);
    return 'success: diet record added for runner ' || p_runner_id;
exception
    when others then
        return 'error: ' || sqlerrm;
end;
$$;

grant execute on function runner_schema.add_diet_record to runner_app_role;