CREATE TABLE IF NOT EXISTS disciplina (
    id_disciplina BIGINT NOT NULL AUTO_INCREMENT,
    nome_disciplina VARCHAR(255) NOT NULL,
    id_professor BIGINT NOT NULL,
    PRIMARY KEY (id_disciplina),

    CONSTRAINT fk_disciplina_professor
        FOREIGN KEY (id_professor)
        REFERENCES professor(id_professor)
);