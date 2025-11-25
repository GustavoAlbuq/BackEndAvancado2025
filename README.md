AlunoOnline API – README

Descrição

API REST desenvolvida em Spring Boot para gerenciamento acadêmico.
Possui autenticação com JWT, controle de acesso por Roles e documentação via Swagger.
Banco de dados utilizado: MySQL (projeto migrado de PostgreSQL para MySQL).

⸻

Tecnologias
	•	Java 17
	•	Spring Boot
	•	Spring Web
	•	Spring Data JPA
	•	Spring Security + JWT
	•	MySQL
	•	Swagger/OpenAPI

Como rodar

1. Configure o MySQL
Crie o banco:
CREATE DATABASE alunoonline;

2. Ajuste o application.properties
spring.datasource.url=jdbc:mysql://localhost:3306/alunoonline
spring.datasource.username=root
spring.datasource.password=SENHA

spring.jpa.hibernate.ddl-auto=update
spring.jpa.show-sql=true
spring.jpa.properties.hibernate.dialect=org.hibernate.dialect.MySQLDialect

3. Executar:
mvn spring-boot:run

Swagger
Após rodar:
http://localhost:8080/swagger-ui/index.html

Autenticação (JWT)
	•	Login gera token.
	•	Rotas protegidas exigem:
Authorization: Bearer TOKEN
Roles disponíveis: ADMIN, PROFESSOR, ALUNO.

Criar usuários manualmente

Use senhas criptografadas em BCrypt:

INSERT INTO usuarios (login, senha, role)
VALUES ('admin', '$2a$10$...', 'ADMIN');

Sobre a migração PostgreSQL → MySQL

Ajustes feitos:
	•	Troca do driver
	•	Alteração da URL de conexão
	•	Alteração do dialect Hibernate
Nada mais precisou ser alterado devido ao uso do JPA.
