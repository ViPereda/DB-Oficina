drop database IF exists oficina;
CREATE DATABASE oficina;
USE oficina;

CREATE TABLE Cliente (
    ID_Cliente INT AUTO_INCREMENT PRIMARY KEY,
    Tipo ENUM('Fisica', 'Juridica') NOT NULL,
    CPF_CNPJ VARCHAR(20) UNIQUE NOT NULL,
    Nome_RazaoSocial VARCHAR(150) NOT NULL,
    Telefone VARCHAR(20),
    Email VARCHAR(100)
);

CREATE TABLE Veiculo (
    Placa VARCHAR(10) PRIMARY KEY,
    Chassi VARCHAR(50) UNIQUE NOT NULL,
    Marca VARCHAR(50) NOT NULL,
    Modelo VARCHAR(50) NOT NULL,
    Ano_Fabricacao INT NOT NULL,
    Cor VARCHAR(30)
);

CREATE TABLE Funcionario (
    ID_Funcionario INT AUTO_INCREMENT PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    CPF VARCHAR(14) UNIQUE NOT NULL,
    Cargo VARCHAR(50),
    Especialidade VARCHAR(50)
);

CREATE TABLE Fornecedor (
    ID_Fornecedor INT AUTO_INCREMENT PRIMARY KEY,
    Razao_Social VARCHAR(150) NOT NULL,
    CNPJ VARCHAR(20) UNIQUE NOT NULL,
    Telefone VARCHAR(20)
);

CREATE TABLE Servico (
    ID_Servico INT AUTO_INCREMENT PRIMARY KEY,
    Descricao VARCHAR(150) NOT NULL,
    Preco_Tabela DECIMAL(10,2) NOT NULL,
    Tempo_Estimado DECIMAL(5,2) -- Ex: 1.5 para 1h30min
);

CREATE TABLE Cliente_Veiculo (
    ID_Cliente_Veiculo INT AUTO_INCREMENT PRIMARY KEY,
    ID_Cliente INT NOT NULL,
    Placa VARCHAR(10) NOT NULL,
    Data_Inicio_Posse DATE NOT NULL,
    Data_Fim_Posse DATE, -- Pode ser nulo se ainda for o dono atual
    FOREIGN KEY (ID_Cliente) REFERENCES Cliente(ID_Cliente) ON DELETE RESTRICT,
    FOREIGN KEY (Placa) REFERENCES Veiculo(Placa) ON DELETE RESTRICT
);

CREATE TABLE Peca (
    ID_Peca INT AUTO_INCREMENT PRIMARY KEY,
    ID_Fornecedor INT NOT NULL,
    Nome_Peca VARCHAR(100) NOT NULL,
    Preco_Custo DECIMAL(10,2) NOT NULL,
    Preco_Venda DECIMAL(10,2) NOT NULL,
    Quantidade_Estoque INT DEFAULT 0,
    Estoque_Minimo INT DEFAULT 5,
    FOREIGN KEY (ID_Fornecedor) REFERENCES Fornecedor(ID_Fornecedor) ON DELETE RESTRICT
);

CREATE TABLE Ordem_Servico (
    Numero_OS INT AUTO_INCREMENT PRIMARY KEY,
    Placa VARCHAR(10) NOT NULL,
    ID_Funcionario INT NOT NULL,
    Data_Abertura DATE NOT NULL,
    Data_Fechamento DATE,
    Status ENUM('Orcamento', 'Aprovado', 'Em Andamento', 'Concluido', 'Cancelado') DEFAULT 'Orcamento',
    Diagnostico TEXT,
    Valor_Total DECIMAL(10,2) DEFAULT 0.00,
    FOREIGN KEY (Placa) REFERENCES Veiculo(Placa) ON DELETE RESTRICT,
    FOREIGN KEY (ID_Funcionario) REFERENCES Funcionario(ID_Funcionario) ON DELETE RESTRICT
);

CREATE TABLE Itens_OS_Pecas (
    Numero_OS INT NOT NULL,
    ID_Peca INT NOT NULL,
    Quantidade INT NOT NULL,
    Preco_Unitario_Cobrado DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (Numero_OS, ID_Peca),
    FOREIGN KEY (Numero_OS) REFERENCES Ordem_Servico(Numero_OS) ON DELETE CASCADE,
    FOREIGN KEY (ID_Peca) REFERENCES Peca(ID_Peca) ON DELETE RESTRICT
);

CREATE TABLE Itens_OS_Servicos (
    Numero_OS INT NOT NULL,
    ID_Servico INT NOT NULL,
    Valor_Cobrado DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (Numero_OS, ID_Servico),
    FOREIGN KEY (Numero_OS) REFERENCES Ordem_Servico(Numero_OS) ON DELETE CASCADE,
    FOREIGN KEY (ID_Servico) REFERENCES Servico(ID_Servico) ON DELETE RESTRICT
);

CREATE TABLE Pagamento (
    ID_Pagamento INT AUTO_INCREMENT PRIMARY KEY,
    Numero_OS INT NOT NULL,
    Forma_Pagamento ENUM('Dinheiro', 'Cartao_Credito', 'Cartao_Debito', 'Pix', 'Boleto') NOT NULL,
    Parcelas INT DEFAULT 1,
    Valor_Parcela DECIMAL(10,2) NOT NULL,
    Data_Vencimento DATE NOT NULL,
    Status_Pagamento ENUM('Pendente', 'Pago', 'Atrasado', 'Cancelado') DEFAULT 'Pendente',
    FOREIGN KEY (Numero_OS) REFERENCES Ordem_Servico(Numero_OS) ON DELETE CASCADE
);

INSERT INTO Cliente (Tipo, CPF_CNPJ, Nome_RazaoSocial, Telefone, Email) VALUES 
('Fisica', '111.111.111-11', 'Ana Souza', '(11) 91111-1111', 'ana@email.com'),
('Fisica', '222.222.222-22', 'Bruno Costa', '(11) 92222-2222', 'bruno@email.com'),
('Fisica', '333.333.333-33', 'Carlos Eduardo', '(11) 93333-3333', 'carlos@email.com'),
('Fisica', '444.444.444-44', 'Daniela Lima', '(11) 94444-4444', 'daniela@email.com'),
('Juridica', '55.555.555/0001-55', 'Logística Express LTDA', '(11) 5555-5555', 'frota@logexpress.com'),
('Fisica', '666.666.666-66', 'Fernanda Alves', '(11) 96666-6666', 'fernanda@email.com'),
('Fisica', '777.777.777-77', 'Gabriel Rocha', '(11) 97777-7777', 'gabriel@email.com'),
('Juridica', '88.888.888/0001-88', 'Pizzaria do Bairro', '(11) 8888-8888', 'contato@pizzaria.com'),
('Fisica', '999.999.999-99', 'Helena Mendes', '(11) 99999-9999', 'helena@email.com'),
('Fisica', '101.101.101-10', 'Igor Santos', '(11) 91010-1010', 'igor@email.com'),
('Fisica', '202.202.202-20', 'Juliana Silva', '(11) 92020-2020', 'juliana@email.com'),
('Juridica', '30.303.303/0001-30', 'Locadora Viaje Bem', '(11) 3030-3030', 'manutencao@viajebem.com'),
('Fisica', '404.404.404-40', 'Leonardo Pinto', '(11) 94040-4040', 'leonardo@email.com'),
('Fisica', '505.505.505-50', 'Mariana Carvalho', '(11) 95050-5050', 'mariana@email.com'),
('Fisica', '606.606.606-60', 'Nicolas Ferreira', '(11) 96060-6060', 'nicolas@email.com');

INSERT INTO Veiculo (Placa, Chassi, Marca, Modelo, Ano_Fabricacao, Cor) VALUES 
('AAA1A11', '1AB23456789CDE001', 'Fiat', 'Argo', 2020, 'Vermelho'),
('BBB2B22', '1AB23456789CDE002', 'Chevrolet', 'Onix', 2019, 'Prata'),
('CCC3C33', '1AB23456789CDE003', 'Volkswagen', 'Polo', 2022, 'Branco'),
('DDD4D44', '1AB23456789CDE004', 'Hyundai', 'HB20', 2018, 'Preto'),
('EEE5E55', '1AB23456789CDE005', 'Renault', 'Kangoo', 2015, 'Branco'),
('FFF6F66', '1AB23456789CDE006', 'Honda', 'Civic', 2021, 'Cinza'),
('GGG7G77', '1AB23456789CDE007', 'Toyota', 'Corolla', 2017, 'Prata'),
('HHH8H88', '1AB23456789CDE008', 'Fiat', 'Fiorino', 2016, 'Branco'),
('III9I99', '1AB23456789CDE009', 'Jeep', 'Compass', 2023, 'Branco'),
('JJJ0J00', '1AB23456789CDE010', 'Ford', 'Ka', 2019, 'Vermelho'),
('KKK1K11', '1AB23456789CDE011', 'Nissan', 'Kicks', 2020, 'Azul'),
('LLL2L22', '1AB23456789CDE012', 'Chevrolet', 'Spin', 2021, 'Prata'),
('MMM3M33', '1AB23456789CDE013', 'Peugeot', '208', 2022, 'Preto'),
('NNN4N44', '1AB23456789CDE014', 'Citroen', 'C3', 2018, 'Prata'),
('OOO5O55', '1AB23456789CDE015', 'Volkswagen', 'Amarok', 2019, 'Branco');

INSERT INTO Cliente_Veiculo (ID_Cliente, Placa, Data_Inicio_Posse) VALUES 
(1, 'AAA1A11', '2020-01-10'), (2, 'BBB2B22', '2019-05-20'), (3, 'CCC3C33', '2022-03-15'),
(4, 'DDD4D44', '2018-08-11'), (5, 'EEE5E55', '2015-11-01'), (6, 'FFF6F66', '2021-02-28'),
(7, 'GGG7G77', '2017-07-07'), (8, 'HHH8H88', '2016-09-12'), (9, 'III9I99', '2023-01-05'),
(10, 'JJJ0J00', '2019-12-10'), (11, 'KKK1K11', '2020-06-18'), (12, 'LLL2L22', '2021-04-22'),
(13, 'MMM3M33', '2022-09-30'), (14, 'NNN4N44', '2018-10-14'), (15, 'OOO5O55', '2019-11-25');

INSERT INTO Funcionario (Nome, CPF, Cargo, Especialidade) VALUES 
('Carlos Mecânico', '999.888.777-66', 'Mecânico Chefe', 'Motor e Suspensão'),
('Ana Elétrica', '555.444.333-22', 'Eletricista Automotiva', 'Elétrica e Injeção'),
('Roberto Freios', '111.222.888-99', 'Mecânico', 'Freios e Direção'),
('Marcos Atendente', '333.444.555-66', 'Consultor Técnico', 'Atendimento');

INSERT INTO Fornecedor (Razao_Social, CNPJ, Telefone) VALUES 
('AutoPeças Distribuidora SA', '98.765.432/0001-11', '(11) 5555-6666'),
('Borrachas e Cia LTDA', '12.345.678/0002-22', '(11) 4444-3333');

INSERT INTO Peca (ID_Fornecedor, Nome_Peca, Preco_Custo, Preco_Venda, Quantidade_Estoque, Estoque_Minimo) VALUES 
(1, 'Óleo de Motor 5W30 (Litro)', 25.00, 45.00, 50, 10),
(1, 'Filtro de Óleo', 15.00, 35.00, 20, 5),
(1, 'Pastilha de Freio (Par)', 60.00, 120.00, 12, 4),
(1, 'Disco de Freio (Unidade)', 80.00, 160.00, 8, 4),
(1, 'Filtro de Ar do Motor', 20.00, 40.00, 15, 5),
(1, 'Filtro de Combustível', 22.00, 45.00, 10, 3),
(2, 'Correia Dentada', 45.00, 95.00, 6, 2),
(2, 'Tensor da Correia', 70.00, 140.00, 6, 2),
(1, 'Vela de Ignição (Unidade)', 15.00, 30.00, 40, 16),
(1, 'Bomba D Água', 120.00, 250.00, 4, 2),
(1, 'Amortecedor Dianteiro (Unidade)', 180.00, 350.00, 10, 4),
(2, 'Bucha da Bandeja', 15.00, 35.00, 30, 8),
(1, 'Bateria 60Ah', 200.00, 380.00, 5, 2),
(1, 'Lâmpada H4 (Farol)', 10.00, 25.00, 20, 10),
(2, 'Palheta do Limpador (Par)', 30.00, 65.00, 15, 5);

INSERT INTO Servico (Descricao, Preco_Tabela, Tempo_Estimado) VALUES 
('Troca de Óleo e Filtro', 50.00, 0.50),
('Troca de Pastilhas e Discos de Freio', 120.00, 1.50),
('Alinhamento e Balanceamento', 100.00, 1.00),
('Revisão Geral Preventiva', 250.00, 3.00),
('Troca de Correia Dentada e Tensor', 300.00, 4.00),
('Troca de Velas', 60.00, 1.00),
('Limpeza de Bicos Injetores', 150.00, 2.00),
('Troca de Amortecedores Dianteiros', 200.00, 2.50),
('Troca de Embreagem', 450.00, 6.00),
('Higienização de Ar Condicionado', 90.00, 1.00),
('Troca de Bateria e Teste de Alternador', 40.00, 0.50),
('Substituição de Lâmpadas', 20.00, 0.25),
('Troca de Fluido de Arrefecimento', 80.00, 1.00),
('Troca de Fluido de Freio', 90.00, 1.00),
('Diagnóstico Computadorizado (Scanner)', 150.00, 1.00);

INSERT INTO Ordem_Servico (Numero_OS, Placa, ID_Funcionario, Data_Abertura, Data_Fechamento, Status, Diagnostico, Valor_Total) VALUES 
(1, 'AAA1A11', 1, '2023-11-01', '2023-11-02', 'Concluido', 'Troca de óleo e filtro preventiva.', 265.00),
(2, 'BBB2B22', 3, '2023-11-05', '2023-11-06', 'Concluido', 'Barulho ao frear. Troca de pastilhas e discos.', 560.00),
(3, 'CCC3C33', 2, '2023-11-10', '2023-11-10', 'Concluido', 'Carro não dava partida. Bateria substituída.', 420.00),
(4, 'DDD4D44', 1, '2023-11-12', NULL, 'Em Andamento', 'Troca do kit correia dentada (manutenção de 60 mil km).', 535.00),
(5, 'EEE5E55', 1, '2023-11-15', '2023-11-18', 'Concluido', 'Revisão geral de frota (óleo, filtros, velas).', 820.00),
(6, 'FFF6F66', 2, '2023-11-20', NULL, 'Aprovado', 'Troca de lâmpada queimada e palhetas ressecadas.', 135.00),
(7, 'GGG7G77', 3, '2023-11-22', NULL, 'Orcamento', 'Suspensão batendo. Necessita amortecedores e buchas novos.', 1140.00),
(8, 'HHH8H88', 1, '2023-11-25', '2023-11-26', 'Concluido', 'Vazamento de água. Substituição da bomba.', 330.00),
(9, 'III9I99', 2, '2023-12-01', '2023-12-02', 'Cancelado', 'Cliente desistiu da higienização do ar.', 130.00),
(10, 'JJJ0J00', 3, '2023-12-05', '2023-12-05', 'Concluido', 'Pedal de freio baixo. Feita sangria e troca de fluido.', 90.00),
(11, 'KKK1K11', 1, '2023-12-10', '2023-12-13', 'Concluido', 'Embreagem patinando. Substituição completa.', 450.00),
(12, 'LLL2L22', 2, '2023-12-12', NULL, 'Em Andamento', 'Falha na aceleração. Limpeza de bicos e velas novas.', 420.00),
(13, 'MMM3M33', 3, '2023-12-15', '2023-12-15', 'Concluido', 'Alinhamento e balanceamento de rotina.', 100.00),
(14, 'NNN4N44', 1, '2023-12-18', NULL, 'Aprovado', 'Troca de óleo simples.', 230.00),
(15, 'OOO5O55', 2, '2023-12-20', NULL, 'Orcamento', 'Pastilhas gastas, necessidade de troca imediata.', 240.00);

INSERT INTO Itens_OS_Pecas (Numero_OS, ID_Peca, Quantidade, Preco_Unitario_Cobrado) VALUES 
(1, 1, 4, 45.00), (1, 2, 1, 35.00),
(2, 3, 1, 120.00), (2, 4, 2, 160.00),
(3, 13, 1, 380.00),
(4, 7, 1, 95.00), (4, 8, 1, 140.00),
(5, 1, 4, 45.00), (5, 2, 1, 35.00), (5, 5, 1, 40.00), (5, 6, 1, 45.00), (5, 9, 4, 30.00),
(6, 14, 2, 25.00), (6, 15, 1, 65.00),
(7, 11, 2, 350.00), (7, 12, 4, 35.00),
(8, 10, 1, 250.00),
(9, 5, 1, 40.00),
(12, 9, 4, 30.00),
(14, 1, 4, 45.00),
(15, 3, 1, 120.00);

INSERT INTO Itens_OS_Servicos (Numero_OS, ID_Servico, Valor_Cobrado) VALUES 
(1, 1, 50.00),
(2, 2, 120.00),
(3, 11, 40.00),
(4, 5, 300.00),
(5, 4, 250.00), (5, 15, 150.00),
(6, 12, 20.00),
(7, 8, 200.00), (7, 3, 100.00),
(8, 13, 80.00),
(9, 10, 90.00),
(10, 14, 90.00),
(11, 9, 450.00),
(12, 7, 150.00), (12, 15, 150.00),
(13, 3, 100.00),
(14, 1, 50.00),
(15, 2, 120.00);

INSERT INTO Pagamento (Numero_OS, Forma_Pagamento, Parcelas, Valor_Parcela, Data_Vencimento, Status_Pagamento) VALUES 
(1, 'Cartao_Credito', 1, 265.00, '2023-12-02', 'Pago'),
(2, 'Pix', 1, 560.00, '2023-11-06', 'Pago'),
(3, 'Cartao_Debito', 1, 420.00, '2023-11-10', 'Pago'),
(4, 'Boleto', 1, 535.00, '2023-11-25', 'Pendente'),
(5, 'Boleto', 1, 820.00, '2023-12-18', 'Pago'),
(6, 'Dinheiro', 1, 135.00, '2023-11-20', 'Pendente'),
-- OS 7 é orçamento, não gera pagamento ainda
(8, 'Pix', 1, 330.00, '2023-11-26', 'Pago'),
(9, 'Cartao_Credito', 1, 130.00, '2023-12-02', 'Cancelado'),
(10, 'Dinheiro', 1, 90.00, '2023-12-05', 'Pago'),
(11, 'Cartao_Credito', 3, 150.00, '2024-01-13', 'Pago'),
(12, 'Pix', 1, 420.00, '2023-12-15', 'Pendente'),
(13, 'Pix', 1, 100.00, '2023-12-15', 'Pago'),
(14, 'Cartao_Debito', 1, 230.00, '2023-12-18', 'Pendente');
-- OS 15 é orçamento, não gera pagamento

-- Pergunta 1: "Quais são os nossos clientes corporativos (empresas/frotas) e como posso contatá-los?"
-- Regras aplicadas: Recuperação simples (SELECT), Filtro (WHERE) e Ordenação (ORDER BY).
SELECT 
    Nome_RazaoSocial, 
    CPF_CNPJ, 
    Telefone, 
    Email 
FROM Cliente 
WHERE Tipo = 'Juridica' 
ORDER BY Nome_RazaoSocial ASC;

-- Pergunta 2: "Qual é o valor total financeiro que tenho parado no meu estoque de peças no momento?"
-- Regras aplicadas: Atributo derivado (Multiplicação) e Ordenação.
SELECT 
    Nome_Peca, 
    Quantidade_Estoque, 
    Preco_Custo, 
    (Quantidade_Estoque * Preco_Custo) AS Valor_Total_Investido_Estoque 
FROM Peca 
ORDER BY Valor_Total_Investido_Estoque DESC;

UPDATE Peca 
SET Quantidade_Estoque = 1 
WHERE ID_Peca = 10;

-- Pergunta 3: "Quais peças estão com o estoque no limite ou abaixo do mínimo, e para qual fornecedor devo ligar para repor?"
-- Regras aplicadas: Junção entre tabelas (JOIN), Filtro (WHERE) e Ordenação.
SELECT 
    P.Nome_Peca, 
    P.Quantidade_Estoque, 
    P.Estoque_Minimo, 
    F.Razao_Social AS Nome_Fornecedor, 
    F.Telefone AS Contato_Fornecedor
FROM Peca P
JOIN Fornecedor F ON P.ID_Fornecedor = F.ID_Fornecedor
WHERE P.Quantidade_Estoque <= P.Estoque_Minimo
ORDER BY P.Quantidade_Estoque ASC;

-- Pergunta 4: "Quais mecânicos geraram mais de R$ 500,00 em receitas apenas com Ordens de Serviço concluídas?"
-- Regras aplicadas: Junção (JOIN), Filtro (WHERE), Agrupamento (GROUP BY), Filtro de Grupo (HAVING) e Ordenação.
SELECT 
    F.Nome AS Mecanico, 
    SUM(OS.Valor_Total) AS Receita_Total_Gerada
FROM Ordem_Servico OS
JOIN Funcionario F ON OS.ID_Funcionario = F.ID_Funcionario
WHERE OS.Status = 'Concluido'
GROUP BY F.Nome
HAVING SUM(OS.Valor_Total) > 500.00
ORDER BY Receita_Total_Gerada DESC;

-- Pergunta 5: "Qual é o histórico detalhado dos veículos, seus donos atuais, e há quantos dias eles possuem o carro?"
-- Regras aplicadas: Múltiplas Junções (JOIN), Atributo Derivado Complexo (Cálculo de Datas) e Ordenação.
SELECT 
    C.Nome_RazaoSocial AS Cliente, 
    V.Marca, 
    V.Modelo, 
    V.Placa, 
    CV.Data_Inicio_Posse,
    DATEDIFF(IFNULL(CV.Data_Fim_Posse, CURDATE()), CV.Data_Inicio_Posse) AS Dias_Com_O_Veiculo
FROM Cliente_Veiculo CV
JOIN Cliente C ON CV.ID_Cliente = C.ID_Cliente
JOIN Veiculo V ON CV.Placa = V.Placa
ORDER BY Dias_Com_O_Veiculo DESC;