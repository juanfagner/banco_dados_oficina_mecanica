-- Criação do banco de dados para o cenário de Oficina Mecânica
CREATE SCHEMA IF NOT EXISTS oficina_mecanica;
USE oficina_mecanica;

-- 1. Tabela Cliente
CREATE TABLE Cliente (
    idCliente INT AUTO_INCREMENT PRIMARY KEY,
    Nome VARCHAR(45) NOT NULL,
    CPF CHAR(11) NOT NULL UNIQUE,
    Telefone VARCHAR(15),
    Endereco VARCHAR(100)
);

-- 2. Tabela Veiculo
CREATE TABLE Veiculo (
    idVeiculo INT AUTO_INCREMENT PRIMARY KEY,
    Placa CHAR(7) NOT NULL UNIQUE,
    Marca VARCHAR(45) NOT NULL,
    Modelo VARCHAR(45) NOT NULL,
    Ano YEAR,
    Cliente_idCliente INT NOT NULL,
    FOREIGN KEY (Cliente_idCliente) REFERENCES Cliente(idCliente)
);

-- 3. Tabela Equipe (Um conjunto de mecânicos que atende a OS)
CREATE TABLE Equipe (
    idEquipe INT AUTO_INCREMENT PRIMARY KEY,
    Nome_Equipe VARCHAR(45) NOT NULL
);

-- 4. Tabela Mecânico
CREATE TABLE Mecanico (
    idMecanico INT AUTO_INCREMENT PRIMARY KEY,
    Nome VARCHAR(45) NOT NULL,
    Endereco VARCHAR(100),
    Especialidade VARCHAR(45) NOT NULL,
    Equipe_idEquipe INT NOT NULL,
    FOREIGN KEY (Equipe_idEquipe) REFERENCES Equipe(idEquipe)
);

-- 5. Tabela Ordem de Serviço (OS)
CREATE TABLE Ordem_Servico (
    idOS INT AUTO_INCREMENT PRIMARY KEY,
    Data_Emissao DATE NOT NULL,
    Data_Conclusao DATE,
    Valor_Total FLOAT DEFAULT 0,
    Status ENUM('Em Análise', 'Aguardando Aprovação', 'Aprovado', 'Em Execução', 'Concluído', 'Cancelado') DEFAULT 'Em Análise',
    Equipe_idEquipe INT NOT NULL,
    Veiculo_idVeiculo INT NOT NULL,
    FOREIGN KEY (Equipe_idEquipe) REFERENCES Equipe(idEquipe),
    FOREIGN KEY (Veiculo_idVeiculo) REFERENCES Veiculo(idVeiculo)
);

-- 6. Tabela Serviço
CREATE TABLE Servico (
    idServico INT AUTO_INCREMENT PRIMARY KEY,
    Descricao VARCHAR(45) NOT NULL,
    Valor_Mao_Obra FLOAT NOT NULL
);

-- 7. Tabela Peça
CREATE TABLE Peca (
    idPeca INT AUTO_INCREMENT PRIMARY KEY,
    Descricao VARCHAR(45) NOT NULL,
    Valor_Peca FLOAT NOT NULL
);

-- 8. Tabela de Relacionamento OS_has_Servico (N:M)
CREATE TABLE OS_has_Servico (
    Ordem_Servico_idOS INT,
    Servico_idServico INT,
    Quantidade INT DEFAULT 1,
    PRIMARY KEY (Ordem_Servico_idOS, Servico_idServico),
    FOREIGN KEY (Ordem_Servico_idOS) REFERENCES Ordem_Servico(idOS),
    FOREIGN KEY (Servico_idServico) REFERENCES Servico(idServico)
);

-- 9. Tabela de Relacionamento OS_has_Peca (N:M)
CREATE TABLE OS_has_Peca (
    Ordem_Servico_idOS INT,
    Peca_idPeca INT,
    Quantidade INT DEFAULT 1,
    PRIMARY KEY (Ordem_Servico_idOS, Peca_idPeca),
    FOREIGN KEY (Ordem_Servico_idOS) REFERENCES Ordem_Servico(idOS),
    FOREIGN KEY (Peca_idPeca) REFERENCES Peca(idPeca)
);
