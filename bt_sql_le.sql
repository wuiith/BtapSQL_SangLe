create database bookworm;
use bookworm;

create table authors (
    id int auto_increment primary key,
    full_name varchar(255) not null,
    birth_year int,
    nationality varchar(100)
);

create table books (
    id int auto_increment primary key,
    book_name varchar(255) not null,
    category varchar(100),
    author_id int,
    price decimal(10,2) not null default 0 check (price >= 0),
    publish_year int,
    constraint fk_books_authors 
    foreign key (author_id) 
    references authors(id)
);

create table customers (
    id int auto_increment primary key,
    full_name varchar(255) not null,
    email varchar(255) not null unique,
    phone varchar(20) not null unique,
    registration_date date
);