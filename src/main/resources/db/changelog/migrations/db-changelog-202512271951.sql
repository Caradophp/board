--liquibase formatted sql
--changeset luciano:202512271951
--comment: cards table create

create table if not exists CARDS (
    id bigint auto_increment primary key,
    title varchar(50) not null,
    description varchar(255) not null,
    `order` int not null,
    board_column_id bigint not null,
    constraint boards_column__cards_fk foreign key (board_column_id) references BOARDS_COLUMNS(id) on delete cascade
) engine=InnoDB;

--rollback DROP TABLE CARDS