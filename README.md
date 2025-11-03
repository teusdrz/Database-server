# Prova de Proficiência PostgreSQL - Sistema de Auxílio Transporte

## Visão Geral

Este projeto implementa um sistema completo de gerenciamento de auxílio transporte em PostgreSQL, desenvolvido como prova técnica para demonstrar competências avançadas em banco de dados relacionais.

## Estrutura da Solução

### 1. Modelagem de Dados

**funcionarios**: Cadastro completo de funcionários com validações de integridade  
**solicitacoes_auxilio**: Controle de solicitações com status tipado via ENUM  
**pagamentos**: Registro de pagamentos efetuados com métodos diversos  
**log_auditoria**: Sistema de auditoria completa de operações  

### 2. Características Técnicas Implementadas

**Integridade Referencial**
- Foreign Keys entre todas as tabelas relacionadas
- Constraints de validação para valores monetários
- Unique constraints para matrículas e comprovantes

**Otimização de Performance**
- Índices estratégicos em colunas de busca frequente
- Otimização para consultas temporais e filtros por status
- Estrutura otimizada para relatórios gerenciais

**Sistema de Auditoria**
- Log automático de todas as operações DML
- Rastreabilidade completa de mudanças de dados
- Armazenamento em formato JSONB para flexibilidade

### 3. Implementações Técnicas por Questão

**Questão 1 - Consultas Relacionais Avançadas**  
Implementação de relatório de solicitações aprovadas utilizando INNER JOIN otimizado com filtros temporais para últimos 6 meses, ordenação por departamento e valor.

**Questão 2 - Análise Agregada com Métricas**  
Relatório mensal com estatísticas consolidadas utilizando GROUP BY, funções agregadas e cláusula HAVING para filtrar períodos com mais de 10 solicitações.

**Questão 3 - Automação via Triggers**  
Trigger automático para atualização de status em pagamentos com registro simultâneo em log de auditoria, garantindo consistência de dados.

**Questão 4 - Stored Procedures com Validações**  
Procedimento armazenado para cancelamento de solicitações com validações de regras de negócio, tratamento de exceções e retorno de mensagens estruturadas.

**Questão 5 - Análise Avançada com Window Functions**  
Sistema de ranking departamental utilizando Window Functions para identificação de top gastadores com cálculos proporcionais por departamento.

## Stack Tecnológica

- PostgreSQL 14+
- PL/pgSQL para procedimentos armazenados
- JSONB para dados semi-estruturados de auditoria
- Window Functions para análises estatísticas avançadas
- Sistema de Triggers para automação de processos

## Dataset de Validação

O sistema inclui dataset realista para testes:
- 20 funcionários distribuídos em 5 departamentos operacionais
- 35 solicitações com distribuição temporal estratégica
- 20 pagamentos vinculados a solicitações aprovadas
- Logs de auditoria para demonstração de rastreabilidade

## Execução e Instalação

```bash
# Conectar ao PostgreSQL
psql -d postgres

# Executar script completo
\i prova_proficiencia_postgresql.sql
```

## Estrutura Organizacional do Código

```
1. CRIAÇÃO DAS TABELAS     - Modelagem completa com constraints
2. INSERÇÃO DE DADOS       - Dataset estruturado para validação
3. QUESTÕES DA PROVA       - Implementações técnicas específicas
4. TESTES E VALIDAÇÕES     - Casos de teste funcionais
```

## Validação de Qualidade

Todos os componentes foram submetidos a testes rigorosos:
- Execução completa sem erros ou warnings
- Validação funcional de triggers e procedures
- Verificação de integridade referencial
- Análise de performance das consultas implementadas
- Testes de casos extremos e tratamento de erros

## Observações Técnicas

- Implementação seguindo boas práticas PostgreSQL
- Queries otimizadas para performance em ambiente produtivo
- Código estruturado e documentado para manutenibilidade
- Tratamento robusto de erros e exceções
- Compliance com requisitos de auditoria empresarial
- Arquitetura escalável para crescimento de dados

---

**Desenvolvido por:** Matheus Vinícius dos Reis Souza  
**Data:** Novembro 2025  
**Finalidade:** Prova Técnica RTech Solutions
