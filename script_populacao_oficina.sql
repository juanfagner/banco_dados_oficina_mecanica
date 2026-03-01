USE oficina_mecanica;

-- ==========================================
-- 1. Inserção de Dados: Cliente
-- ==========================================
-- Cadastrando clientes (Pessoas Físicas) com dados de contato e endereço.
INSERT INTO Cliente (Nome, CPF, Telefone, Endereco) VALUES
('Carlos Mendes', '11122233344', '(11) 98765-4321', 'Rua das Flores, 123 - Centro, São Paulo/SP'),
('Fernanda Silva', '55566677788', '(11) 91234-5678', 'Av. Paulista, 1500 - Bela Vista, São Paulo/SP'),
('Roberto Souza', '99988877766', '(21) 99888-7777', 'Rua Copacabana, 45 - Copacabana, Rio de Janeiro/RJ'),
('Juliana Costa', '33344455566', '(31) 97777-8888', 'Av. Afonso Pena, 200 - Centro, Belo Horizonte/MG'),
('Marcos Oliveira', '11133355577', '(41) 96666-5555', 'Rua XV de Novembro, 80 - Centro, Curitiba/PR');

-- ==========================================
-- 2. Inserção de Dados: Veiculo
-- ==========================================
-- Vinculando os veículos aos clientes cadastrados acima.
INSERT INTO Veiculo (Placa, Marca, Modelo, Ano, Cliente_idCliente) VALUES
('ABC1D23', 'Toyota', 'Corolla', 2018, 1), -- Veículo do Carlos (Cliente 1)
('XYZ9A87', 'Honda', 'Civic', 2021, 2), -- Veículo da Fernanda (Cliente 2)
('DEF4G56', 'Chevrolet', 'Onix', 2019, 3), -- Veículo do Roberto (Cliente 3)
('GHI7H89', 'Volkswagen', 'Polo', 2020, 4), -- Veículo da Juliana (Cliente 4)
('JKL0M12', 'Ford', 'Ka', 2017, 5), -- Veículo do Marcos (Cliente 5)
('MNO3P45', 'Toyota', 'Hilux', 2022, 1); -- Segundo veículo do Carlos (Cliente 1)

-- ==========================================
-- 3. Inserção de Dados: Equipe
-- ==========================================
-- Criando as equipes de trabalho da oficina para dividir as responsabilidades da OS.
INSERT INTO Equipe (Nome_Equipe) VALUES
('Equipe Motor e Transmissão'),
('Equipe Suspensão e Freios'),
('Equipe Elétrica e Ar Condicionado');

-- ==========================================
-- 4. Inserção de Dados: Mecanico
-- ==========================================
-- Cadastrando mecânicos alocados em suas respectivas equipes.
INSERT INTO Mecanico (Nome, Endereco, Especialidade, Equipe_idEquipe) VALUES
('João Mecânico', 'Rua Oficina A, 10', 'Motor', 1),
('Paulo Câmbio', 'Rua Oficina B, 20', 'Transmissão', 1),
('Beto Freios', 'Rua Oficina C, 30', 'Freios', 2),
('Ricardo Suspensão', 'Rua Oficina D, 40', 'Alinhamento', 2),
('Lucas Elétrica', 'Rua Oficina E, 50', 'Eletricista Auto', 3);

-- ==========================================
-- 5. Inserção de Dados: Servico
-- ==========================================
-- Catálogo de serviços com os valores padrão de mão de obra.
INSERT INTO Servico (Descricao, Valor_Mao_Obra) VALUES
('Revisão Completa', 300.00),
('Troca de Óleo e Filtros', 100.00),
('Alinhamento e Balanceamento', 150.00),
('Troca de Pastilhas de Freio', 120.00),
('Limpeza de Bicos Injetores', 200.00),
('Higienização do Ar Condicionado', 180.00);

-- ==========================================
-- 6. Inserção de Dados: Peça
-- ==========================================
-- Catálogo de peças disponíveis no estoque da oficina.
INSERT INTO Peca (Descricao, Valor_Peca) VALUES
('Óleo Sintético 5W30 (Litro)', 45.00),
('Filtro de Óleo', 35.00),
('Filtro de Ar', 40.00),
('Jogo de Pastilhas de Freio', 150.00),
('Bateria 60Ah', 400.00),
('Correia Dentada', 180.00);

-- ==========================================
-- 7. Inserção de Dados: Ordem_Servico (OS)
-- ==========================================
-- Gerando Ordens de Serviço ligando a data, status, equipe responsável e veículo.
-- O Valor_Total inicial é 0 ou arbitrário, seria atualizado por Trigger na vida real.
INSERT INTO Ordem_Servico (Data_Emissao, Data_Conclusao, Valor_Total, Status, Equipe_idEquipe, Veiculo_idVeiculo) VALUES
('2023-10-01', '2023-10-05', 525.00, 'Concluído', 1, 1), -- OS 1: Corolla, Equipe 1, Concluído
('2023-10-10', NULL, 0.00, 'Em Análise', 2, 2), -- OS 2: Civic, Equipe 2, Em Análise
('2023-10-12', '2023-10-15', 270.00, 'Aprovado', 2, 3), -- OS 3: Onix, Equipe 2, Aprovado
('2023-10-15', NULL, 0.00, 'Aguardando Aprovação', 3, 4), -- OS 4: Polo, Equipe 3, Aguardando
('2023-10-20', '2023-10-20', 100.00, 'Cancelado', 1, 5); -- OS 5: Ka, Equipe 1, Cancelado (apenas cobraram visita/avaliação)

-- ==========================================
-- 8. Inserção de Dados: OS_has_Servico
-- ==========================================
-- Relacionando quais serviços foram feitos/orçados em cada OS com a quantidade de horas ou kits de mão de obra.
INSERT INTO OS_has_Servico (Ordem_Servico_idOS, Servico_idServico, Quantidade) VALUES
(1, 1, 1), -- OS 1: 1x Revisão Completa (R$ 300)
(1, 2, 1), -- OS 1: 1x Troca de Óleo e Filtros (R$ 100)
(2, 4, 1), -- OS 2: 1x Troca de Pastilhas (R$ 120)
(3, 3, 1), -- OS 3: 1x Alinhamento/Balanceamento (R$ 150)
(4, 6, 1); -- OS 4: 1x Higienização Ar Condicionado (R$ 180)

-- ==========================================
-- 9. Inserção de Dados: OS_has_Peca
-- ==========================================
-- Relacionando quais peças foram utilizadas/orçadas em cada OS com a devida quantidade.
INSERT INTO OS_has_Peca (Ordem_Servico_idOS, Peca_idPeca, Quantidade) VALUES
(1, 1, 4), -- OS 1: 4 Litros de Óleo (4 * 45 = 180 => ValorOS atualizado para serviços:400 + peças:180. Só que nesse cenário manual, inserimos fixo 525 como desconto lá na tabela OS)
(1, 2, 1), -- OS 1: 1 Filtro de Óleo
(2, 4, 1), -- OS 2: 1 Jogo de Pastilhas
(4, 3, 1); -- OS 4: 1 Filtro de Ar (Filtro Cabine, etc)

-- Fim do Script de População
