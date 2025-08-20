-- ============================================================================
-- REMOÇÃO DE TABELAS EXISTENTES 
-- ============================================================================

DROP TABLE IF EXISTS avaliacao CASCADE;
DROP TABLE IF EXISTS presenca CASCADE;
DROP TABLE IF EXISTS inscricao CASCADE;
DROP TABLE IF EXISTS aluno_monitoria CASCADE;
DROP TABLE IF EXISTS monitor CASCADE;
DROP TABLE IF EXISTS horario_monitoria CASCADE;
DROP TABLE IF EXISTS monitoria CASCADE;
DROP TABLE IF EXISTS sala_comum CASCADE;
DROP TABLE IF EXISTS laboratorio CASCADE;
DROP TABLE IF EXISTS sala CASCADE;
DROP TABLE IF EXISTS disciplina CASCADE;
DROP TABLE IF EXISTS contato_professor CASCADE;
DROP TABLE IF EXISTS professor CASCADE;
DROP TABLE IF EXISTS contato_aluno CASCADE;
DROP TABLE IF EXISTS aluno CASCADE;

-- ============================================================================
-- TABELAS PRINCIPAIS
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Tabela: aluno
-- Descrição: Armazena informações dos alunos
-- ----------------------------------------------------------------------------
CREATE TABLE aluno (
    matricula VARCHAR(20) PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    semestre VARCHAR(10) NOT NULL,
    curso VARCHAR(100) NOT NULL,

    CONSTRAINT matricula_matricula
        UNIQUE (matricula)
);

COMMENT ON TABLE aluno IS 'Tabela de cadastro de alunos da';
COMMENT ON COLUMN aluno.matricula IS 'Número de matrícula único do aluno';
COMMENT ON COLUMN aluno.nome IS 'Nome completo do aluno';
COMMENT ON COLUMN aluno.semestre IS 'Semestre atual do aluno';
COMMENT ON COLUMN aluno.curso IS 'Curso de graduação do aluno';

-- ----------------------------------------------------------------------------
-- Tabela: contato_aluno
-- Descrição: Armazena os contatos dos alunos (telefone, email, etc.)
-- ----------------------------------------------------------------------------
CREATE TABLE contato_aluno (
    id SERIAL PRIMARY KEY,
    matricula VARCHAR(20) NOT NULL,
    tipo VARCHAR(20) NOT NULL,
    valor VARCHAR(100) NOT NULL,
    
    CONSTRAINT fk_contato_aluno_matricula 
        FOREIGN KEY (matricula) REFERENCES aluno(matricula) ON DELETE CASCADE
);

COMMENT ON TABLE contato_aluno IS 'Contatos dos alunos (email, telefone, etc.)';
COMMENT ON COLUMN contato_aluno.tipo IS 'Tipo de contato (email, telefone, celular)';
COMMENT ON COLUMN contato_aluno.valor IS 'Valor do contato (endereço de email ou número)';

-- ----------------------------------------------------------------------------
-- Tabela: professor
-- Descrição: Cadastro dos professores 
-- ----------------------------------------------------------------------------
CREATE TABLE professor (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    departamento VARCHAR(50) NOT NULL
);

COMMENT ON TABLE professor IS 'Cadastro de professores da';
COMMENT ON COLUMN professor.nome IS 'Nome completo do professor';
COMMENT ON COLUMN professor.departamento IS 'Departamento ao qual o professor pertence';

-- ----------------------------------------------------------------------------
-- Tabela: contato_professor
-- Descrição: Contatos dos professores
-- ----------------------------------------------------------------------------
CREATE TABLE contato_professor (
    id SERIAL PRIMARY KEY,
    professor_id INT NOT NULL,
    tipo VARCHAR(20) NOT NULL,
    valor VARCHAR(100) NOT NULL,

    CONSTRAINT fk_contato_professor_id 
        FOREIGN KEY (professor_id) REFERENCES professor(id) ON DELETE CASCADE
);

COMMENT ON TABLE contato_professor IS 'Contatos dos professores';
COMMENT ON COLUMN contato_professor.tipo IS 'Tipo de contato (email, telefone, ramal)';
COMMENT ON COLUMN contato_professor.valor IS 'Valor do contato';

-- ----------------------------------------------------------------------------
-- Tabela: disciplina
-- Descrição: Disciplinas oferecidas 
-- ----------------------------------------------------------------------------
CREATE TABLE disciplina (
    codigo VARCHAR(20) PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    carga_horaria INT NOT NULL,
    semestre INT NOT NULL,
    professor_id INT,

    CONSTRAINT chk_carga_horaria 
        CHECK (carga_horaria > 0),
    
    CONSTRAINT fk_disciplina_professor
        FOREIGN KEY (professor_id) REFERENCES professor(id) ON DELETE SET NULL
);

COMMENT ON TABLE disciplina IS 'Disciplinas oferecidas pela';
COMMENT ON COLUMN disciplina.codigo IS 'Código único da disciplina';
COMMENT ON COLUMN disciplina.nome IS 'Nome da disciplina';
COMMENT ON COLUMN disciplina.carga_horaria IS 'Carga horária total da disciplina';
COMMENT ON COLUMN disciplina.semestre IS 'Semestre em que a disciplina é oferecida';

-- ============================================================================
-- ESTRUTURA FÍSICA - SALAS E LABORATÓRIOS
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Tabela: sala
-- Descrição: Salas disponíveis 
-- ----------------------------------------------------------------------------
CREATE TABLE sala (
    numero VARCHAR(10) NOT NULL PRIMARY KEY,
    capacidade INT NOT NULL,
    recurso VARCHAR(100) NOT NULL,

    CONSTRAINT chk_capacidade 
        CHECK (capacidade > 0)
);

COMMENT ON TABLE sala IS 'Salas disponíveis para atividades acadêmicas';
COMMENT ON COLUMN sala.numero IS 'Número identificador da sala';
COMMENT ON COLUMN sala.capacidade IS 'Capacidade máxima de pessoas na sala';
COMMENT ON COLUMN sala.recurso IS 'Recursos disponíveis na sala';

-- ----------------------------------------------------------------------------
-- Tabela: laboratorio
-- Descrição: Laboratórios de informática
-- ----------------------------------------------------------------------------
CREATE TABLE laboratorio (
    id SERIAL PRIMARY KEY,
    numero_computadores INT NOT NULL,
    sala_numero VARCHAR(10) NOT NULL,

    CONSTRAINT chk_numero_computadores 
        CHECK (numero_computadores > 0),

    CONSTRAINT fk_laboratorio_sala
        FOREIGN KEY (sala_numero) REFERENCES sala(numero) ON DELETE CASCADE
);

COMMENT ON TABLE laboratorio IS 'Laboratórios de informática';
COMMENT ON COLUMN laboratorio.numero_computadores IS 'Quantidade de computadores disponíveis';

-- ----------------------------------------------------------------------------
-- Tabela: sala_comum
-- Descrição: Salas de aula comuns
-- ----------------------------------------------------------------------------
CREATE TABLE sala_comum (
    id SERIAL PRIMARY KEY,
    sala_numero VARCHAR(10) NOT NULL,
    
    CONSTRAINT fk_sala_comum_sala
        FOREIGN KEY (sala_numero) REFERENCES sala(numero) ON DELETE CASCADE
);

COMMENT ON TABLE sala_comum IS 'Salas de aula convencionais';

-- ============================================================================
-- SISTEMA DE MONITORIA
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Tabela: monitoria
-- Descrição: Monitorias oferecidas
-- ----------------------------------------------------------------------------
CREATE TABLE monitoria (
    id SERIAL PRIMARY KEY,
    numero_sala VARCHAR(10) NOT NULL,
    disciplina_codigo VARCHAR(20) NOT NULL,
    duracao INT NOT NULL,
    status_monitoria CHAR(1) DEFAULT 'A' NOT NULL,

    CONSTRAINT chk_duracao 
        CHECK (duracao > 0),

    CONSTRAINT chk_status_monitoria
        CHECK (status_monitoria IN ('A', 'I')),
    
    CONSTRAINT fk_monitoria_sala
        FOREIGN KEY (numero_sala) REFERENCES sala(numero) ON DELETE CASCADE,
    
    CONSTRAINT fk_monitoria_disciplina
        FOREIGN KEY (disciplina_codigo) REFERENCES disciplina(codigo) ON DELETE CASCADE
);

COMMENT ON TABLE monitoria IS 'Monitorias oferecidas pela';
COMMENT ON COLUMN monitoria.duracao IS 'Duração da monitoria em horas';
COMMENT ON COLUMN monitoria.status_monitoria IS 'Status da monitoria (A=Ativo, I=Inativo)';

-- ----------------------------------------------------------------------------
-- Tabela: horario_monitoria
-- Descrição: Horários das monitorias
-- ----------------------------------------------------------------------------
CREATE TABLE horario_monitoria (
    id SERIAL PRIMARY KEY,
    monitoria_id INT NOT NULL,
    dia VARCHAR(10) NOT NULL,
    hora_inicio TIME NOT NULL,
    hora_fim TIME NOT NULL,
    
    CONSTRAINT chk_hora_inicio 
        CHECK (hora_inicio < hora_fim),
    
    CONSTRAINT fk_horario_monitoria
        FOREIGN KEY (monitoria_id) REFERENCES monitoria(id) ON DELETE CASCADE
);

COMMENT ON TABLE horario_monitoria IS 'Horários de funcionamento das monitorias';
COMMENT ON COLUMN horario_monitoria.dia IS 'Dia da semana da monitoria';
COMMENT ON COLUMN horario_monitoria.hora_inicio IS 'Horário de início da monitoria';
COMMENT ON COLUMN horario_monitoria.hora_fim IS 'Horário de término da monitoria';

-- ----------------------------------------------------------------------------
-- Tabela: monitor
-- Descrição: Monitores cadastrados
-- ----------------------------------------------------------------------------
CREATE TABLE monitor (
    matricula VARCHAR(20) PRIMARY KEY,
    data_inicio DATE NOT NULL,
    data_fim DATE,
    avaliacao DECIMAL(3,2),
    monitoria_id INT NOT NULL,
    
    CONSTRAINT chk_avaliacao 
        CHECK (avaliacao >= 0 AND avaliacao <= 10),
    
    CONSTRAINT chk_data_periodo
        CHECK (data_fim IS NULL OR data_fim >= data_inicio),
    
    CONSTRAINT fk_monitor_aluno 
        FOREIGN KEY (matricula) REFERENCES aluno(matricula)
        ON DELETE CASCADE ON UPDATE CASCADE,
    
    CONSTRAINT fk_monitor_monitoria
        FOREIGN KEY (monitoria_id) REFERENCES monitoria(id) ON DELETE CASCADE
);

COMMENT ON TABLE monitor IS 'Alunos monitores cadastrados';
COMMENT ON COLUMN monitor.data_inicio IS 'Data de início da monitoria';
COMMENT ON COLUMN monitor.data_fim IS 'Data de término da monitoria';
COMMENT ON COLUMN monitor.avaliacao IS 'Avaliação do monitor (0-10)';

-- ----------------------------------------------------------------------------
-- Tabela: aluno_monitoria
-- Descrição: Alunos participantes de monitorias
-- ----------------------------------------------------------------------------
CREATE TABLE aluno_monitoria (
    matricula VARCHAR(20) PRIMARY KEY,
    
    CONSTRAINT fk_aluno_monitoria 
        FOREIGN KEY (matricula) REFERENCES aluno(matricula)
        ON DELETE CASCADE ON UPDATE CASCADE
);

COMMENT ON TABLE aluno_monitoria IS 'Alunos participantes de monitorias';

-- ============================================================================
-- CONTROLE DE PARTICIPAÇÃO
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Tabela: inscricao
-- Descrição: Inscrições de alunos em monitorias
-- ----------------------------------------------------------------------------
CREATE TABLE inscricao (
    id SERIAL PRIMARY KEY,
    matricula VARCHAR(20) NOT NULL,
    monitoria_id INT NOT NULL,
    
    CONSTRAINT fk_inscricao_aluno
        FOREIGN KEY (matricula) REFERENCES aluno(matricula) ON DELETE CASCADE,
    
    CONSTRAINT fk_inscricao_monitoria
        FOREIGN KEY (monitoria_id) REFERENCES monitoria(id) ON DELETE CASCADE
);

COMMENT ON TABLE inscricao IS 'Inscrições de alunos em monitorias';

-- ----------------------------------------------------------------------------
-- Tabela: presenca
-- Descrição: Controle de presença dos alunos
-- ----------------------------------------------------------------------------
CREATE TABLE presenca (
    id SERIAL PRIMARY KEY,
    inscricao_id INT NOT NULL,
    data_presenca DATE NOT NULL,
    status_presenca CHAR(1) DEFAULT 'P' NOT NULL,

    CONSTRAINT chk_status_presenca 
        CHECK (status_presenca IN ('P', 'F')),
    
    CONSTRAINT fk_presenca_inscricao
        FOREIGN KEY (inscricao_id) REFERENCES inscricao(id) ON DELETE CASCADE
);

COMMENT ON TABLE presenca IS 'Controle de presença dos alunos nas monitorias';
COMMENT ON COLUMN presenca.data_presenca IS 'Data da presença registrada';
COMMENT ON COLUMN presenca.status_presenca IS 'Status da presença (P=Presente, F=Falta)';

-- ----------------------------------------------------------------------------
-- Tabela: avaliacao
-- Descrição: Avaliações dos monitores pelos alunos
-- ----------------------------------------------------------------------------
CREATE TABLE avaliacao (
    id SERIAL PRIMARY KEY,
    matricula_aluno VARCHAR(20) NOT NULL,
    matricula_monitor VARCHAR(20) NOT NULL,
    nota DECIMAL(3,2),
    comentario VARCHAR(255),
    data_avaliacao DATE NOT NULL,

    CONSTRAINT chk_nota 
        CHECK (nota >= 0 AND nota <= 10),
    
    CONSTRAINT fk_avaliacao_aluno
        FOREIGN KEY (matricula_aluno) REFERENCES aluno(matricula) ON DELETE CASCADE,
    
    CONSTRAINT fk_avaliacao_monitor
        FOREIGN KEY (matricula_monitor) REFERENCES monitor(matricula) ON DELETE CASCADE
);

COMMENT ON TABLE avaliacao IS 'Avaliações dos monitores realizadas pelos alunos';
COMMENT ON COLUMN avaliacao.nota IS 'Nota atribuída ao monitor (0-10)';
COMMENT ON COLUMN avaliacao.comentario IS 'Comentário opcional sobre a monitoria';
COMMENT ON COLUMN avaliacao.data_avaliacao IS 'Data da avaliação';
