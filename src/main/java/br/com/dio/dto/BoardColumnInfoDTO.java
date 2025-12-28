package br.com.dio.dto;

import br.com.dio.persistence.entitys.BoardColumnKindEnum;

public record BoardColumnInfoDTO(Long id, int order, BoardColumnKindEnum kind) {
}