
drop database tradedb;
create database tradedb;
use tradedb;

drop table trade_statement;
create table trade_statement (
    trade_no varchar(20) primary key,
    trade_date date not null,
    customer_name varchar(50) not null,
    item_name varchar(50) not null,
    qty int not null,
    unit_price int not null,
    supply_amount int not null,
    vat int not null,
    total_amount int not null
);

select * from trade_statement;