CREATE TABLE IF NOT EXISTS matricula_aluno (
    id_matricula BIGINT NOT NULL AUTO_INCREMENT,
    id_aluno BIGINT NOT NULL,
    id_disciplina BIGINT NOT NULL,
    nota_1 DOUBLE NOT NULL,
    nota_2 DOUBLE NOT NULL,
    status_aluno VARCHAR(50),
    PRIMARY KEY (id_matricula),

    CONSTRAINT fk_matricula_aluno
        FOREIGN KEY (id_aluno)
        REFERENCES aluno(id_aluno),

    CONSTRAINT fk_matricula_disciplina
        FOREIGN KEY (id_disciplina)
        REFERENCES disciplina(id_disciplina)
);