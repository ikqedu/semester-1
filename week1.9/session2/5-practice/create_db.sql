pragma foreign_keys =  on;
.mode box;

begin;

create table Branch(
    branch_id integer primary key,
    street text not null,
    city text not null,
    postcode text not null
) strict;


create table Staff(
    staff_id integer primary key,
    name text not null,
    role text,
    branch integer,
    foreign key (branch) references Branch(branch_id)
) strict;

insert into Branch(street, city, postcode)
    values
    ('Bragg Street', 'Leeds', 'LS1 ABB'),
    ('Parkinson Street', 'Leeds', 'LS1 ABC');

insert into Staff(name)
    values('Mr C');

update Staff
    set role = 'Cashier', branch = 1
    where staff_id = 1;

insert into Staff(name, role, branch)
    values
        ('Mr M', 'Manager', 1),
        ('Mr C2', 'Cashier', 1);

commit;

-- create table Staff(
--     staff_id int primary key not null,
-- );