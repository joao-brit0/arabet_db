create schema arabet;

CREATE TABLE arabet.Utilizador (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    senha VARCHAR(255) NOT NULL,
    tipo_utilizador VARCHAR(20) NOT NULL
);

insert into arabet.utilizador (id, nome, email, senha, tipo_utilizador) values 
(123, 'João Pedro', 'joaopedro@gmail.com', 1234, 'adm');

select * from arabet.utilizador;

update arabet.utilizador set nome = 'Pedro' where id = 123;

select id from arabet.utilizador where id = 123 

CREATE TABLE arabet.Apostador (
    id_utilizador INT PRIMARY KEY REFERENCES arabet.Utilizador(id) ON DELETE CASCADE,
    cpf VARCHAR(14) UNIQUE NOT NULL,
    dataNascimento DATE NOT NULL
);

CREATE TABLE arabet.ADM (
    id_utilizador INT PRIMARY KEY REFERENCES arabet.Utilizador(id) ON DELETE CASCADE
);


CREATE TABLE arabet.Carteira (
    id SERIAL PRIMARY KEY,
    id_apostador INT UNIQUE NOT NULL REFERENCES arabet.Apostador(id_utilizador) ON DELETE CASCADE,
    saldoAtual DECIMAL(10,2) DEFAULT 0.00,
    saldoEmApostas DECIMAL(10,2) DEFAULT 0.00
);


CREATE TABLE arabet.Estadio (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    localizacao VARCHAR(255) NOT NULL
);

CREATE TABLE arabet.Equipa ( 
    id SERIAL PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    cidade VARCHAR(255) NOT NULL
);


CREATE TABLE arabet.Partida (
    id SERIAL PRIMARY KEY,
    id_estadio INT NOT NULL REFERENCES arabet.Estadio(id),
    id_equipa_mandante INT NOT NULL REFERENCES arabet.Equipa(id),
    id_equipa_visitante INT NOT NULL REFERENCES arabet.Equipa(id),
    dataHora TIMESTAMP NOT NULL,
    placarOficial VARCHAR(50),
    status VARCHAR(20) NOT NULL
);


CREATE TABLE arabet.Categoria (
    id SERIAL PRIMARY KEY,
    id_partida INT NOT NULL REFERENCES arabet.Partida(id) ON DELETE CASCADE,
    nome VARCHAR(255) NOT NULL
);

CREATE TABLE arabet.Palpite (
    id SERIAL PRIMARY KEY,
    id_categoria INT NOT NULL REFERENCES arabet.Categoria(id) ON DELETE CASCADE,
    nome VARCHAR(255) NOT NULL,
    odd DECIMAL(6,2) NOT NULL,
    vencedor BOOLEAN
);


CREATE TABLE arabet.Aposta (
    id SERIAL PRIMARY KEY,
    id_apostador INT NOT NULL REFERENCES arabet.Apostador(id_utilizador),
    id_palpite INT NOT NULL REFERENCES arabet.Palpite(id),
    valorInvestido DECIMAL(10,2) NOT NULL,
    cotacaoNoMomento DECIMAL(6,2) NOT NULL,
    status VARCHAR(20) NOT NULL 
);

CREATE TABLE arabet.Transacao (
    id SERIAL PRIMARY KEY,
    id_carteira INT NOT NULL REFERENCES arabet.Carteira(id),
    id_aposta INT REFERENCES arabet.Aposta(id), 
    valor DECIMAL(10,2) NOT NULL,
    data TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    tipo VARCHAR(20) NOT NULL 
);