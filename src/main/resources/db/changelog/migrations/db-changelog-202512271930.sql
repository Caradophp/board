--liquibase formatted sql
--changeset luciano:202512271930
--comment: boards_columns table create

create table if not exists BOARDS_COLUMNS (
    id bigint auto_increment primary key,
    nome varchar(50) not null,
    `order` int not null,
    kind varchar(7) not null,
    board_id bigint not null,
    constraint boards__boards_columns_fk foreign key (board_id) references BOARDS(id) on delete cascade,
    constraint id_order_uk unique unique_board_id_order (board_id, `order`)
) engine=InnoDB;

--rollback DROP TABLE BOARDS_COLUMNS