--liquibase formatted sql
--changeset luciano:202512271957
--comment: blocks table create

create table if not exists BLOCKS (
    id bigint auto_increment primary key,
    block_at timestamp default CURRENT_TIMESTAMP,
    block_reason varchar(255) not null,
    unblock_at timestamp null,
    unblock_reason varchar(255) null,
    card_id bigint not null,
    constraint cards_blocks_id foreign key (card_id) references CARDS(id) on delete cascade
) engine=InnoDB;

--rollback DROP TABLE BLOCKS