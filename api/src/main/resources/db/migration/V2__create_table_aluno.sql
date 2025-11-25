CREATE TABLE IF NOT EXISTS aluno (
    id_aluno BIGINT NOT NULL AUTO_INCREMENT,
    nome_aluno VARCHAR(255) NOT NULL,
    email_aluno VARCHAR(255) NOT NULL,
    cpf_aluno VARCHAR(20) NOT NULL,
    PRIMARY KEY (id_aluno)
);