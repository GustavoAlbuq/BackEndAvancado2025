package br.com.alunoonline.api.dto;

public record DadosCriacaoAlunoDTO(
        String nome,
        String cpf,
        String email,
        String senha
) {
}