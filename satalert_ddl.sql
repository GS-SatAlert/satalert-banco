-- ============================================================
-- SATALERT - Script DDL
-- Ordem: sequences -> tabelas -> constraints
-- Rodar no SQL Developer conectado como satalert
-- ============================================================

-- SEQUENCES
CREATE SEQUENCE seq_regiao      START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_satelite    START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_alerta      START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_ocorrencia  START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_usuario     START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_notificacao START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;

-- TABELA: TB_REGIAO
CREATE TABLE TB_REGIAO (
    id_regiao    NUMBER         DEFAULT seq_regiao.NEXTVAL PRIMARY KEY,
    nm_regiao    VARCHAR2(100)  NOT NULL,
    ds_estado    VARCHAR2(50)   NOT NULL,
    nr_latitude  NUMBER(10,6)   NOT NULL,
    nr_longitude NUMBER(10,6)   NOT NULL,
    ds_bioma     VARCHAR2(50),
    dt_cadastro  DATE           DEFAULT SYSDATE NOT NULL
);

-- TABELA: TB_SATELITE
CREATE TABLE TB_SATELITE (
    id_satelite  NUMBER         DEFAULT seq_satelite.NEXTVAL PRIMARY KEY,
    nm_satelite  VARCHAR2(100)  NOT NULL,
    ds_orbita    VARCHAR2(50)   NOT NULL,
    nm_operadora VARCHAR2(100)  NOT NULL,
    nr_altitude  NUMBER(8,2),
    dt_lancamento DATE
);

-- TABELA: TB_ALERTA
CREATE TABLE TB_ALERTA (
    id_alerta      NUMBER        DEFAULT seq_alerta.NEXTVAL PRIMARY KEY,
    tp_alerta      VARCHAR2(30)  NOT NULL,
    nr_temperatura NUMBER(5,2),
    nr_fumaca      NUMBER(5,2),
    nr_area_ha     NUMBER(10,2),
    nr_cobertura   NUMBER(5,2),
    ds_nivel_risco VARCHAR2(20)  DEFAULT 'BAIXO' NOT NULL,
    dt_deteccao    DATE          DEFAULT SYSDATE NOT NULL,
    CONSTRAINT chk_tp_alerta CHECK (tp_alerta IN ('QUEIMADA','DESMATAMENTO')),
    CONSTRAINT chk_nivel_risco CHECK (ds_nivel_risco IN ('BAIXO','MEDIO','CRITICO'))
);

-- TABELA: TB_OCORRENCIA
CREATE TABLE TB_OCORRENCIA (
    id_ocorrencia NUMBER        DEFAULT seq_ocorrencia.NEXTVAL PRIMARY KEY,
    id_regiao     NUMBER        NOT NULL,
    id_alerta     NUMBER        NOT NULL,
    dt_ocorrencia DATE          DEFAULT SYSDATE NOT NULL,
    dt_resolucao  DATE,
    ds_status     VARCHAR2(20)  DEFAULT 'ATIVO' NOT NULL,
    ds_observacao VARCHAR2(500),
    CONSTRAINT fk_oc_regiao  FOREIGN KEY (id_regiao)  REFERENCES TB_REGIAO(id_regiao),
    CONSTRAINT fk_oc_alerta  FOREIGN KEY (id_alerta)  REFERENCES TB_ALERTA(id_alerta),
    CONSTRAINT chk_oc_status CHECK (ds_status IN ('ATIVO','RESOLVIDO','MONITORANDO'))
);

-- TABELA: TB_OCORRENCIA_SATELITE (chave composta)
CREATE TABLE TB_OCORRENCIA_SATELITE (
    id_ocorrencia NUMBER NOT NULL,
    id_satelite   NUMBER NOT NULL,
    dt_passagem   DATE   DEFAULT SYSDATE NOT NULL,
    nr_cobertura  NUMBER(5,2),
    CONSTRAINT pk_oc_sat  PRIMARY KEY (id_ocorrencia, id_satelite),
    CONSTRAINT fk_os_oc   FOREIGN KEY (id_ocorrencia) REFERENCES TB_OCORRENCIA(id_ocorrencia),
    CONSTRAINT fk_os_sat  FOREIGN KEY (id_satelite)   REFERENCES TB_SATELITE(id_satelite)
);

-- TABELA: TB_USUARIO
CREATE TABLE TB_USUARIO (
    id_usuario   NUMBER        DEFAULT seq_usuario.NEXTVAL PRIMARY KEY,
    nm_usuario   VARCHAR2(100) NOT NULL,
    ds_email     VARCHAR2(150) NOT NULL UNIQUE,
    ds_senha     VARCHAR2(255) NOT NULL,
    ds_role      VARCHAR2(30)  DEFAULT 'ROLE_USER' NOT NULL,
    ds_telefone  VARCHAR2(20),
    id_regiao    NUMBER,
    dt_cadastro  DATE          DEFAULT SYSDATE NOT NULL,
    CONSTRAINT fk_us_regiao FOREIGN KEY (id_regiao) REFERENCES TB_REGIAO(id_regiao)
);

-- TABELA: TB_NOTIFICACAO
CREATE TABLE TB_NOTIFICACAO (
    id_notificacao NUMBER        DEFAULT seq_notificacao.NEXTVAL PRIMARY KEY,
    id_usuario     NUMBER        NOT NULL,
    id_ocorrencia  NUMBER        NOT NULL,
    ds_mensagem    VARCHAR2(500) NOT NULL,
    fl_lida        CHAR(1)       DEFAULT 'N' NOT NULL,
    dt_envio       DATE          DEFAULT SYSDATE NOT NULL,
    CONSTRAINT fk_nt_usuario    FOREIGN KEY (id_usuario)    REFERENCES TB_USUARIO(id_usuario),
    CONSTRAINT fk_nt_ocorrencia FOREIGN KEY (id_ocorrencia) REFERENCES TB_OCORRENCIA(id_ocorrencia),
    CONSTRAINT chk_fl_lida      CHECK (fl_lida IN ('S','N'))
);

-- INDICES para performance
CREATE INDEX idx_oc_regiao   ON TB_OCORRENCIA(id_regiao);
CREATE INDEX idx_oc_alerta   ON TB_OCORRENCIA(id_alerta);
CREATE INDEX idx_oc_status   ON TB_OCORRENCIA(ds_status);
CREATE INDEX idx_nt_usuario  ON TB_NOTIFICACAO(id_usuario);
CREATE INDEX idx_al_tipo     ON TB_ALERTA(tp_alerta);
