CREATE DATABASE controle_chamado;

USE controle_chamado;

CREATE TABLE usuarios (
id_usuario INT AUTO_INCREMENT NOT NULL,
nome VARCHAR(100) NOT NULL,
setor VARCHAR(60) NOT NULL,
PRIMARY KEY (id_usuario)
) default charset = utf8;

CREATE TABLE tecnicos (
id_tecnico INT NOT NULL AUTO_INCREMENT,
nome VARCHAR(100) NOT NULL,
especialidade VARCHAR(60) NOT NULL,
PRIMARY KEY (id_tecnico)
)default charset = utf8;

CREATE TABLE chamados (
    id_chamado INT not null AUTO_INCREMENT,
    descricao VARCHAR(255) NOT NULL,
    prioridade VARCHAR(10) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Aberto',
    data_abertura DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    primary key (id_chamado),

    CONSTRAINT chk_prioridade
        CHECK (prioridade IN ('Baixa', 'Media', 'Alta')),

    CONSTRAINT chk_status
        CHECK (status IN ('Aberto', 'Em andamento', 'Concluido'))
);


ALTER TABLE chamados
ADD COLUMN id_usuario INT NOT NULL,
add foreign key (id_usuario)
references usuarios(id_usuario);

ALTER TABLE chamados
ADD COLUMN id_tecnico INT NULL,
add foreign key (id_tecnico)
references tecnicos(id_tecnico);