--liquibase formatted sql
--changeset luciano:202512271840
--comment: boards table create

create table if not exists BOARDS (
    id bigint auto_increment primary key,
    nome varchar(50) not null
) engine=InnoDB;

--rollback DROP TABLE BOARDS