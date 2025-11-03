
-- ============================================================================
-- PROVA DE PROFICIÊNCIA EM BANCO DE DADOS - POSTGRESQL
-- Sistema de Auxílio Transporte
-- ============================================================================

-- ============================================================================
-- 1. CRIAÇÃO DAS TABELAS
-- ============================================================================

-- Conectar ao banco (executar \c prova_banco_dados no psql)

-- Tabela de funcionários
CREATE TABLE funcionarios (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    matricula VARCHAR(20) UNIQUE NOT NULL,
    departamento VARCHAR(50) NOT NULL,
    cargo VARCHAR(50) NOT NULL,
    salario DECIMAL(10,2) NOT NULL,
    data_admissao DATE NOT NULL,
    status VARCHAR(20) DEFAULT 'ATIVO',
    CHECK (salario > 0)
);

-- Tabela de solicitações de auxílio
CREATE TYPE status_solicitacao AS ENUM ('PENDENTE', 'APROVADO', 'REPROVADO', 'CANCELADO', 'PAGO');

CREATE TABLE solicitacoes_auxilio (
    id SERIAL PRIMARY KEY,
    funcionario_id INTEGER REFERENCES funcionarios(id),
    valor_solicitado DECIMAL(10,2) NOT NULL,
    mes_referencia DATE NOT NULL,
    status status_solicitacao DEFAULT 'PENDENTE',
    justificativa TEXT NOT NULL,
    data_solicitacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    data_aprovacao_reprovacao TIMESTAMP,
    usuario_aprovador VARCHAR(50),
    CHECK (valor_solicitado > 0)
);

-- Tabela de pagamentos
CREATE TABLE pagamentos (
    id SERIAL PRIMARY KEY,
    solicitacao_id INTEGER UNIQUE REFERENCES solicitacoes_auxilio(id),
    valor_pago DECIMAL(10,2) NOT NULL,
    data_pagamento DATE NOT NULL,
    metodo_pagamento VARCHAR(20) NOT NULL,
    numero_comprovante VARCHAR(50) UNIQUE NOT NULL,
    CHECK (valor_pago > 0)
);

-- Tabela de log de auditoria
CREATE TABLE log_auditoria (
    id SERIAL PRIMARY KEY,
    tabela_afetada VARCHAR(50) NOT NULL,
    operacao VARCHAR(10) NOT NULL,
    registro_id INTEGER NOT NULL,
    dados_anteriores JSONB,
    dados_novos JSONB,
    usuario_responsavel VARCHAR(50) NOT NULL,
    data_operacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Índices para performance
CREATE INDEX idx_funcionarios_departamento ON funcionarios(departamento);
CREATE INDEX idx_solicitacoes_status ON solicitacoes_auxilio(status);
CREATE INDEX idx_solicitacoes_mes ON solicitacoes_auxilio(mes_referencia);
CREATE INDEX idx_pagamentos_data ON pagamentos(data_pagamento);

-- ============================================================================
-- 2. INSERÇÃO DE DADOS
-- ============================================================================

-- INSERÇÃO DE DADOS

-- Inserção de funcionários (20 registros)
INSERT INTO funcionarios (nome, matricula, departamento, cargo, salario, data_admissao) VALUES
('Ana Silva Santos', 'FUN001', 'Administrativo', 'Analista Administrativo', 3500.00, '2023-01-15'),
('Carlos Oliveira Lima', 'FUN002', 'Financeiro', 'Contador', 4200.00, '2022-03-20'),
('Maria José Costa', 'FUN003', 'Recursos Humanos', 'Analista RH', 3800.00, '2023-06-10'),
('João Pedro Souza', 'FUN004', 'Tecnologia', 'Desenvolvedor', 5500.00, '2022-08-05'),
('Fernanda Alves', 'FUN005', 'Marketing', 'Coordenadora', 4800.00, '2023-02-28'),
('Roberto Carlos Silva', 'FUN006', 'Vendas', 'Vendedor', 3200.00, '2023-04-12'),
('Patricia Lima Santos', 'FUN007', 'Administrativo', 'Assistente', 2800.00, '2023-07-18'),
('Eduardo Martins', 'FUN008', 'Financeiro', 'Analista', 4000.00, '2022-11-30'),
('Juliana Rodrigues', 'FUN009', 'Recursos Humanos', 'Gerente', 6500.00, '2022-01-08'),
('Marcos Antonio', 'FUN010', 'Tecnologia', 'Analista Sistemas', 4800.00, '2023-05-22'),
('Luciana Ferreira', 'FUN011', 'Marketing', 'Designer', 3600.00, '2023-03-15'),
('Gabriel Santos', 'FUN012', 'Vendas', 'Supervisor', 5200.00, '2022-09-14'),
('Renata Oliveira', 'FUN013', 'Administrativo', 'Coordenadora', 4500.00, '2023-01-30'),
('Diego Silva', 'FUN014', 'Financeiro', 'Assistente', 3000.00, '2023-08-07'),
('Carolina Costa', 'FUN015', 'Recursos Humanos', 'Analista', 3900.00, '2022-12-11'),
('Ricardo Lima', 'FUN016', 'Tecnologia', 'Arquiteto Software', 7200.00, '2022-04-25'),
('Amanda Santos', 'FUN017', 'Marketing', 'Analista', 3400.00, '2023-06-03'),
('Felipe Rodrigues', 'FUN018', 'Vendas', 'Representante', 3100.00, '2023-09-12'),
('Priscila Alves', 'FUN019', 'Administrativo', 'Secretária', 2600.00, '2023-10-01'),
('André Martins', 'FUN020', 'Financeiro', 'Gerente', 6800.00, '2022-02-16');

-- Inserção de solicitações (30+ registros para garantir meses com >10)
INSERT INTO solicitacoes_auxilio (funcionario_id, valor_solicitado, mes_referencia, status, justificativa, data_solicitacao, data_aprovacao_reprovacao, usuario_aprovador) VALUES
-- Agosto 2025 (12 registros)
(1, 280.00, '2025-08-01', 'APROVADO', 'Transporte trabalho presencial', '2025-08-05 09:15:00', '2025-08-06 14:30:00', 'admin.rh'),
(2, 300.00, '2025-08-01', 'APROVADO', 'Transporte adicional agosto', '2025-08-12 14:30:00', '2025-08-13 16:45:00', 'admin.rh'),
(3, 350.00, '2025-08-01', 'PENDENTE', 'Aumento custos transporte', '2025-08-15 11:20:00', NULL, NULL),
(4, 250.00, '2025-08-01', 'CANCELADO', 'Cancelado pelo funcionário', '2025-08-18 11:15:00', NULL, NULL),
(5, 220.00, '2025-08-01', 'APROVADO', 'Auxílio mensal padrão', '2025-08-02 08:45:00', '2025-08-03 16:10:00', 'admin.rh'),
(6, 230.00, '2025-08-01', 'APROVADO', 'Auxílio agosto adicional', '2025-08-20 09:30:00', '2025-08-21 14:15:00', 'admin.rh'),
(7, 190.00, '2025-08-01', 'APROVADO', 'Transporte público', '2025-08-10 10:30:00', '2025-08-12 09:15:00', 'admin.rh'),
(8, 200.00, '2025-08-01', 'REPROVADO', 'Documentação incompleta', '2025-08-30 16:00:00', '2025-08-31 10:30:00', 'admin.rh'),
(9, 275.00, '2025-08-01', 'APROVADO', 'Auxílio transporte regular', '2025-08-08 14:20:00', '2025-08-10 10:30:00', 'admin.rh'),
(10, 420.00, '2025-08-01', 'REPROVADO', 'Valor acima do limite', '2025-08-20 13:45:00', '2025-08-22 11:20:00', 'admin.rh'),
(11, 310.00, '2025-08-01', 'APROVADO', 'Mudança residência', '2025-08-03 09:00:00', '2025-08-05 15:45:00', 'admin.rh'),
(12, 180.00, '2025-08-01', 'CANCELADO', 'Funcionário cancelou', '2025-08-15 16:10:00', NULL, NULL),

-- Julho 2025 (12 registros)
(1, 450.00, '2025-07-01', 'REPROVADO', 'Valor excede limite', '2025-07-15 13:20:00', '2025-07-17 11:10:00', 'admin.rh'),
(2, 185.00, '2025-07-01', 'APROVADO', 'Auxílio transporte aprovado', '2025-07-08 14:50:00', '2025-07-10 15:30:00', 'admin.rh'),
(3, 295.00, '2025-07-01', 'CANCELADO', 'Cancelado pelo solicitante', '2025-07-20 09:25:00', NULL, NULL),
(4, 330.00, '2025-07-01', 'APROVADO', 'Aprovado conforme política', '2025-07-25 16:40:00', '2025-07-27 10:15:00', 'admin.rh'),
(5, 225.00, '2025-07-01', 'APROVADO', 'Auxílio mensal padrão', '2025-07-30 12:10:00', '2025-08-02 14:45:00', 'admin.rh'),
(6, 280.00, '2025-07-01', 'APROVADO', 'Auxílio julho adicional', '2025-07-15 10:00:00', '2025-07-16 14:30:00', 'admin.rh'),
(7, 190.00, '2025-07-01', 'APROVADO', 'Julho adicional', '2025-07-25 16:20:00', '2025-07-26 11:15:00', 'admin.rh'),
(8, 240.00, '2025-07-01', 'APROVADO', 'Transporte julho', '2025-07-01 09:30:00', '2025-07-02 14:15:00', 'admin.rh'),
(9, 320.00, '2025-07-01', 'APROVADO', 'Auxílio aprovado julho', '2025-07-05 11:45:00', '2025-07-07 16:20:00', 'admin.rh'),
(10, 210.00, '2025-07-01', 'APROVADO', 'Solicitação regular julho', '2025-07-10 10:15:00', '2025-07-12 09:40:00', 'admin.rh'),
(11, 270.00, '2025-07-01', 'PENDENTE', 'Pendente julho', '2025-07-20 13:45:00', NULL, NULL),
(12, 230.00, '2025-07-01', 'APROVADO', 'Final julho', '2025-07-28 15:20:00', '2025-07-29 10:45:00', 'admin.rh'),

-- Maio 2025 (11 registros)
(13, 270.00, '2025-05-01', 'APROVADO', 'Maio aprovado', '2025-05-05 11:30:00', '2025-05-07 13:20:00', 'admin.rh'),
(14, 250.00, '2025-05-01', 'APROVADO', 'Auxílio maio', '2025-05-03 08:45:00', '2025-05-05 16:10:00', 'admin.rh'),
(15, 200.00, '2025-05-01', 'APROVADO', 'Maio final', '2025-05-08 09:15:00', '2025-05-10 14:30:00', 'admin.rh'),
(16, 380.00, '2025-05-01', 'REPROVADO', 'Documentos pendentes', '2025-05-10 10:20:00', '2025-05-12 11:45:00', 'admin.rh'),
(17, 160.00, '2025-05-01', 'APROVADO', 'Auxílio maio', '2025-05-02 14:15:00', '2025-05-04 09:30:00', 'admin.rh'),
(18, 340.00, '2025-05-01', 'CANCELADO', 'Cancelamento mudança', '2025-05-15 13:50:00', NULL, NULL),
(19, 290.00, '2025-05-01', 'APROVADO', 'Maio regular', '2025-05-01 08:00:00', '2025-05-03 15:20:00', 'admin.rh'),
(20, 220.00, '2025-05-01', 'APROVADO', 'Maio adicional', '2025-05-20 14:15:00', '2025-05-21 16:30:00', 'admin.rh'),
(1, 310.00, '2025-05-01', 'CANCELADO', 'Maio cancelado', '2025-05-18 11:45:00', NULL, NULL),
(2, 180.00, '2025-05-01', 'APROVADO', 'Maio final', '2025-05-28 15:20:00', '2025-05-29 10:45:00', 'admin.rh'),
(3, 250.00, '2025-05-01', 'APROVADO', 'Maio extra', '2025-05-12 10:30:00', '2025-05-14 16:15:00', 'admin.rh');

INSERT INTO pagamentos (solicitacao_id, valor_pago, data_pagamento, metodo_pagamento, numero_comprovante) VALUES
(1, 280.00, '2025-08-10', 'PIX', 'PIX001020250810'),
(2, 300.00, '2025-08-15', 'TED', 'TED789456123'),
(5, 220.00, '2025-08-08', 'PIX', 'PIX002020250808'),
(6, 230.00, '2025-08-25', 'DOC', 'DOC456123789'),
(7, 190.00, '2025-08-15', 'PIX', 'PIX003020250815'),
(9, 275.00, '2025-08-12', 'CARTÃO', 'CARD789123456'),
(11, 310.00, '2025-08-08', 'TED', 'TED456789123'),
(14, 185.00, '2025-07-12', 'PIX', 'PIX006020250712'),
(16, 330.00, '2025-07-30', 'TED', 'TED852963741'),
(17, 225.00, '2025-08-05', 'DOC', 'DOC159753468'),
(18, 280.00, '2025-07-18', 'PIX', 'PIX007020250718'),
(19, 190.00, '2025-07-28', 'CARTÃO', 'CARD654321789'),
(20, 240.00, '2025-07-05', 'PIX', 'PIX008020250705'),
(22, 210.00, '2025-07-15', 'TED', 'TED753951864'),
(24, 230.00, '2025-07-31', 'TED', 'TED147258369'),
(25, 270.00, '2025-05-12', 'PIX', 'PIX009020250512'),
(26, 250.00, '2025-05-08', 'DOC', 'DOC654987321'),
(27, 200.00, '2025-05-12', 'TED', 'TED963852741'),
(29, 160.00, '2025-05-06', 'PIX', 'PIX010020250506'),
(31, 290.00, '2025-05-05', 'CARTÃO', 'CARD753159864');

-- Inserção de logs de auditoria
INSERT INTO log_auditoria (tabela_afetada, operacao, registro_id, dados_anteriores, dados_novos, usuario_responsavel, data_operacao) VALUES
('funcionarios', 'INSERT', 1, NULL, '{"nome": "Ana Silva Santos", "matricula": "FUN001"}', 'sistema', '2025-10-01 08:30:00'),
('solicitacoes_auxilio', 'INSERT', 1, NULL, '{"funcionario_id": 1, "valor_solicitado": 280.00}', 'usuario.sistema', '2025-08-05 09:15:00'),
('solicitacoes_auxilio', 'UPDATE', 1, '{"status": "PENDENTE"}', '{"status": "APROVADO"}', 'admin.rh', '2025-08-06 14:30:00'),
('pagamentos', 'INSERT', 1, NULL, '{"solicitacao_id": 1, "valor_pago": 280.00}', 'admin.financeiro', '2025-08-10 10:30:00');

-- ============================================================================
-- 3. QUESTÕES DA PROVA
-- ============================================================================

-- QUESTÃO 1 - JOIN e ORDER BY (2,0 pontos)
SELECT 
    f.nome,
    f.matricula,
    f.departamento,
    s.valor_solicitado,
    s.status,
    s.data_solicitacao
FROM funcionarios f
INNER JOIN solicitacoes_auxilio s ON f.id = s.funcionario_id
WHERE s.status = 'APROVADO'
    AND s.data_solicitacao >= CURRENT_DATE - INTERVAL '6 months'
ORDER BY f.departamento ASC, s.valor_solicitado DESC;

-- QUESTÃO 2 - GROUP BY e HAVING (2,0 pontos)

SELECT 
    TO_CHAR(mes_referencia, 'YYYY-MM') as ano_mes,
    COUNT(*) as total_solicitacoes,
    SUM(valor_solicitado) as valor_total,
    ROUND(AVG(valor_solicitado), 2) as valor_medio,
    SUM(CASE WHEN status = 'APROVADO' THEN 1 ELSE 0 END) as solicitacoes_aprovadas
FROM solicitacoes_auxilio
GROUP BY mes_referencia
HAVING COUNT(*) > 10
ORDER BY mes_referencia DESC;

-- QUESTÃO 3 - TRIGGER (2,0 pontos)
CREATE OR REPLACE FUNCTION fn_atualizar_status_pagamento()
RETURNS TRIGGER AS $$
BEGIN
    -- Atualizar status da solicitação para PAGO
    UPDATE solicitacoes_auxilio 
    SET status = 'PAGO'
    WHERE id = NEW.solicitacao_id;
    
    -- Registrar no log de auditoria
    INSERT INTO log_auditoria (
        tabela_afetada, 
        operacao, 
        registro_id, 
        dados_anteriores, 
        dados_novos, 
        usuario_responsavel, 
        data_operacao
    ) VALUES (
        'solicitacoes_auxilio',
        'UPDATE',
        NEW.solicitacao_id,
        '{"status": "APROVADO"}',
        '{"status": "PAGO"}',
        current_user,
        CURRENT_TIMESTAMP
    );
    
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_atualizar_status_pagamento
    AFTER INSERT ON pagamentos
    FOR EACH ROW
    EXECUTE FUNCTION fn_atualizar_status_pagamento();

-- QUESTÃO 4 - STORED PROCEDURE (2,0 pontos)
CREATE OR REPLACE FUNCTION sp_cancelar_solicitacao(
    p_solicitacao_id INTEGER,
    p_motivo TEXT
) RETURNS TEXT AS $$
DECLARE
    v_status_atual status_solicitacao;
    v_resultado TEXT;
BEGIN
    -- Verificar se a solicitação existe e obter status atual
    SELECT status INTO v_status_atual 
    FROM solicitacoes_auxilio 
    WHERE id = p_solicitacao_id;
    
    -- Verificar se solicitação foi encontrada
    IF NOT FOUND THEN
        RETURN 'ERRO: Solicitação com ID ' || p_solicitacao_id || ' não encontrada';
    END IF;
    
    -- Verificar se pode cancelar
    IF v_status_atual = 'PAGO' THEN
        RETURN 'ERRO: Não é possível cancelar solicitação já paga';
    END IF;
    
    -- Atualizar status para CANCELADO
    UPDATE solicitacoes_auxilio 
    SET status = 'CANCELADO'
    WHERE id = p_solicitacao_id;
    
    -- Registrar no log de auditoria
    INSERT INTO log_auditoria (
        tabela_afetada, 
        operacao, 
        registro_id, 
        dados_anteriores, 
        dados_novos, 
        usuario_responsavel, 
        data_operacao
    ) VALUES (
        'solicitacoes_auxilio',
        'UPDATE',
        p_solicitacao_id,
        jsonb_build_object('status', v_status_atual),
        jsonb_build_object('status', 'CANCELADO', 'motivo', p_motivo),
        current_user,
        CURRENT_TIMESTAMP
    );
    
    RETURN 'Solicitação ID ' || p_solicitacao_id || ' cancelada com sucesso. Motivo: ' || p_motivo;
    
EXCEPTION
    WHEN OTHERS THEN
        RETURN 'ERRO: ' || SQLERRM;
END;
$$ LANGUAGE plpgsql;

-- QUESTÃO 5 - SUBCONSULTA e WINDOW FUNCTION (2,0 pontos)
WITH gastos_por_funcionario AS (
    SELECT 
        f.nome,
        f.departamento,
        SUM(p.valor_pago) as total_gasto,
        COUNT(s.id) as qtd_solicitacoes,
        SUM(SUM(p.valor_pago)) OVER (PARTITION BY f.departamento) as total_departamento
    FROM funcionarios f
    INNER JOIN solicitacoes_auxilio s ON f.id = s.funcionario_id
    INNER JOIN pagamentos p ON s.id = p.solicitacao_id
    WHERE s.status = 'APROVADO'
    GROUP BY f.id, f.nome, f.departamento
),
ranking_departamento AS (
    SELECT 
        nome,
        departamento,
        total_gasto,
        qtd_solicitacoes,
        RANK() OVER (PARTITION BY departamento ORDER BY total_gasto DESC) as ranking,
        ROUND((total_gasto / total_departamento * 100), 2) as percentual_departamento
    FROM gastos_por_funcionario
)
SELECT 
    nome,
    departamento,
    total_gasto,
    qtd_solicitacoes,
    ranking,
    percentual_departamento
FROM ranking_departamento
WHERE ranking <= 3
ORDER BY departamento, ranking;

-- ============================================================================
-- 4. TESTES E VALIDAÇÕES
-- ============================================================================

SELECT sp_cancelar_solicitacao(3, 'Teste de cancelamento');

INSERT INTO pagamentos (solicitacao_id, valor_pago, data_pagamento, metodo_pagamento, numero_comprovante)
VALUES (32, 180.00, '2025-11-03', 'PIX', 'PIX_TESTE_001');

SELECT id, status FROM solicitacoes_auxilio WHERE id = 32;

SELECT * FROM log_auditoria WHERE registro_id = 32 ORDER BY data_operacao DESC LIMIT 2;
