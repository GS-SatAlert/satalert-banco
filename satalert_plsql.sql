-- ============================================================
-- SATALERT - Script PL/SQL
-- 6 blocos anônimos, 4 condicionais, 4 loops, 4 cursores,
-- procedures, functions, triggers, package, 5 relatórios
-- ============================================================

SET SERVEROUTPUT ON;

-- ============================================================
-- BLOCO 1: Busca o alerta mais recente de uma região
-- ============================================================
DECLARE
    v_id_regiao    NUMBER := 1;
    v_nm_regiao    TB_REGIAO.nm_regiao%TYPE;
    v_tp_alerta    TB_ALERTA.tp_alerta%TYPE;
    v_nivel_risco  TB_ALERTA.ds_nivel_risco%TYPE;
    v_dt_deteccao  TB_ALERTA.dt_deteccao%TYPE;
BEGIN
    SELECT r.nm_regiao, a.tp_alerta, a.ds_nivel_risco, a.dt_deteccao
    INTO v_nm_regiao, v_tp_alerta, v_nivel_risco, v_dt_deteccao
    FROM TB_REGIAO r
    JOIN TB_OCORRENCIA o ON r.id_regiao = o.id_regiao
    JOIN TB_ALERTA a ON o.id_alerta = a.id_alerta
    WHERE r.id_regiao = v_id_regiao
    AND a.dt_deteccao = (
        SELECT MAX(a2.dt_deteccao)
        FROM TB_OCORRENCIA o2
        JOIN TB_ALERTA a2 ON o2.id_alerta = a2.id_alerta
        WHERE o2.id_regiao = v_id_regiao
    );

    DBMS_OUTPUT.PUT_LINE('=== Ultimo alerta: ' || v_nm_regiao || ' ===');
    DBMS_OUTPUT.PUT_LINE('Tipo: ' || v_tp_alerta);
    DBMS_OUTPUT.PUT_LINE('Nivel: ' || v_nivel_risco);
    DBMS_OUTPUT.PUT_LINE('Data: ' || TO_CHAR(v_dt_deteccao, 'DD/MM/YYYY'));

    IF v_nivel_risco = 'CRITICO' THEN
        DBMS_OUTPUT.PUT_LINE('ATENCAO: regiao em nivel critico!');
    ELSIF v_nivel_risco = 'MEDIO' THEN
        DBMS_OUTPUT.PUT_LINE('Regiao em monitoramento elevado.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Regiao em situacao estavel.');
    END IF;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Nenhum alerta encontrado para a regiao ' || v_id_regiao);
    WHEN TOO_MANY_ROWS THEN
        DBMS_OUTPUT.PUT_LINE('Multiplos alertas encontrados. Use cursor.');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Erro: ' || SQLERRM);
END;
/

-- ============================================================
-- BLOCO 2: Classifica região por quantidade de ocorrências
-- ============================================================
DECLARE
    v_id_regiao    NUMBER := 1;
    v_nm_regiao    TB_REGIAO.nm_regiao%TYPE;
    v_total_oc     NUMBER;
    v_classificacao VARCHAR2(20);
BEGIN
    SELECT r.nm_regiao, COUNT(o.id_ocorrencia)
    INTO v_nm_regiao, v_total_oc
    FROM TB_REGIAO r
    LEFT JOIN TB_OCORRENCIA o ON r.id_regiao = o.id_regiao
    WHERE r.id_regiao = v_id_regiao
    GROUP BY r.nm_regiao;

    IF v_total_oc >= 5 THEN
        v_classificacao := 'ZONA CRITICA';
    ELSIF v_total_oc >= 3 THEN
        v_classificacao := 'ZONA DE RISCO';
    ELSIF v_total_oc >= 1 THEN
        v_classificacao := 'EM MONITORAMENTO';
    ELSE
        v_classificacao := 'SEM OCORRENCIAS';
    END IF;

    DBMS_OUTPUT.PUT_LINE('Regiao: ' || v_nm_regiao);
    DBMS_OUTPUT.PUT_LINE('Total de ocorrencias: ' || v_total_oc);
    DBMS_OUTPUT.PUT_LINE('Classificacao: ' || v_classificacao);
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Regiao nao encontrada.');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Erro inesperado: ' || SQLERRM);
END;
/

-- ============================================================
-- BLOCO 3: Conta satélites que monitoraram uma ocorrência
-- ============================================================
DECLARE
    v_id_ocorrencia NUMBER := 1;
    v_total_sat     NUMBER;
    v_ds_status     TB_OCORRENCIA.ds_status%TYPE;
BEGIN
    SELECT COUNT(os.id_satelite)
    INTO v_total_sat
    FROM TB_OCORRENCIA_SATELITE os
    WHERE os.id_ocorrencia = v_id_ocorrencia;

    SELECT ds_status INTO v_ds_status
    FROM TB_OCORRENCIA
    WHERE id_ocorrencia = v_id_ocorrencia;

    DBMS_OUTPUT.PUT_LINE('Ocorrencia #' || v_id_ocorrencia);
    DBMS_OUTPUT.PUT_LINE('Status: ' || v_ds_status);
    DBMS_OUTPUT.PUT_LINE('Satelites que monitoraram: ' || v_total_sat);

    IF v_total_sat = 0 THEN
        DBMS_OUTPUT.PUT_LINE('AVISO: Nenhum satelite monitorou esta ocorrencia.');
    ELSIF v_total_sat >= 2 THEN
        DBMS_OUTPUT.PUT_LINE('Cobertura confirmada por multiplos satelites.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Cobertura por satelite unico.');
    END IF;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Ocorrencia nao encontrada.');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Erro: ' || SQLERRM);
END;
/

-- ============================================================
-- BLOCO 4: Calcula média de temperatura dos alertas do dia
-- ============================================================
DECLARE
    v_media_temp   NUMBER;
    v_max_temp     NUMBER;
    v_total        NUMBER;
    v_data_ref     DATE := TRUNC(SYSDATE);
BEGIN
    SELECT AVG(nr_temperatura), MAX(nr_temperatura), COUNT(*)
    INTO v_media_temp, v_max_temp, v_total
    FROM TB_ALERTA
    WHERE tp_alerta = 'QUEIMADA'
    AND TRUNC(dt_deteccao) = v_data_ref;

    IF v_total = 0 THEN
        DBMS_OUTPUT.PUT_LINE('Nenhum alerta de queimada registrado hoje.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('=== Estatisticas do dia ===');
        DBMS_OUTPUT.PUT_LINE('Total de alertas: ' || v_total);
        DBMS_OUTPUT.PUT_LINE('Media temperatura: ' || ROUND(v_media_temp, 2) || 'C');
        DBMS_OUTPUT.PUT_LINE('Maxima temperatura: ' || v_max_temp || 'C');

        IF v_media_temp > 80 THEN
            DBMS_OUTPUT.PUT_LINE('Situacao critica no dia!');
        ELSIF v_media_temp > 60 THEN
            DBMS_OUTPUT.PUT_LINE('Situacao de atencao no dia.');
        ELSE
            DBMS_OUTPUT.PUT_LINE('Situacao controlada no dia.');
        END IF;
    END IF;
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Erro ao calcular estatisticas: ' || SQLERRM);
END;
/

-- ============================================================
-- BLOCO 5: Verifica usuário antes de inserir notificação
-- ============================================================
DECLARE
    v_id_usuario   NUMBER := 1;
    v_id_ocorrencia NUMBER := 1;
    v_nm_usuario   TB_USUARIO.nm_usuario%TYPE;
    v_total_nt     NUMBER;
BEGIN
    SELECT nm_usuario INTO v_nm_usuario
    FROM TB_USUARIO
    WHERE id_usuario = v_id_usuario;

    SELECT COUNT(*) INTO v_total_nt
    FROM TB_NOTIFICACAO
    WHERE id_usuario = v_id_usuario
    AND id_ocorrencia = v_id_ocorrencia;

    IF v_total_nt > 0 THEN
        DBMS_OUTPUT.PUT_LINE('Usuario ' || v_nm_usuario || ' ja foi notificado sobre esta ocorrencia.');
    ELSE
        INSERT INTO TB_NOTIFICACAO (id_usuario, id_ocorrencia, ds_mensagem, fl_lida)
        VALUES (v_id_usuario, v_id_ocorrencia, 'Notificacao automatica via bloco PL/SQL', 'N');
        DBMS_OUTPUT.PUT_LINE('Notificacao enviada para: ' || v_nm_usuario);
        COMMIT;
    END IF;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Usuario nao encontrado. Notificacao cancelada.');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Erro ao notificar: ' || SQLERRM);
        ROLLBACK;
END;
/

-- ============================================================
-- BLOCO 6: Resolve ocorrências antigas com temperatura baixa
-- ============================================================
DECLARE
    v_total_atualizadas NUMBER := 0;
    v_nr_temperatura    NUMBER;
    v_id_ocorrencia     NUMBER;

    CURSOR c_ocorrencias_ativas IS
        SELECT o.id_ocorrencia, a.nr_temperatura
        FROM TB_OCORRENCIA o
        JOIN TB_ALERTA a ON o.id_alerta = a.id_alerta
        WHERE o.ds_status = 'ATIVO'
        AND a.tp_alerta = 'QUEIMADA'
        AND a.nr_temperatura < 50;
BEGIN
    FOR rec IN c_ocorrencias_ativas LOOP
        UPDATE TB_OCORRENCIA
        SET ds_status = 'RESOLVIDO', dt_resolucao = SYSDATE
        WHERE id_ocorrencia = rec.id_ocorrencia;
        v_total_atualizadas := v_total_atualizadas + 1;
        DBMS_OUTPUT.PUT_LINE('Ocorrencia #' || rec.id_ocorrencia || ' resolvida. Temp: ' || rec.nr_temperatura || 'C');
    END LOOP;

    IF v_total_atualizadas = 0 THEN
        DBMS_OUTPUT.PUT_LINE('Nenhuma ocorrencia para resolver automaticamente.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Total resolvidas: ' || v_total_atualizadas);
        COMMIT;
    END IF;
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Erro na resolucao automatica: ' || SQLERRM);
        ROLLBACK;
END;
/

-- ============================================================
-- CURSORES EXPLÍCITOS
-- ============================================================

-- CURSOR 1: Relatório de ocorrências ativas por região
DECLARE
    CURSOR c_oc_ativas IS
        SELECT r.nm_regiao, r.ds_estado, COUNT(o.id_ocorrencia) total
        FROM TB_REGIAO r
        JOIN TB_OCORRENCIA o ON r.id_regiao = o.id_regiao
        WHERE o.ds_status = 'ATIVO'
        GROUP BY r.nm_regiao, r.ds_estado
        ORDER BY total DESC;

    v_regiao  VARCHAR2(100);
    v_estado  VARCHAR2(50);
    v_total   NUMBER;
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== Ocorrencias ativas por regiao ===');
    OPEN c_oc_ativas;
    LOOP
        FETCH c_oc_ativas INTO v_regiao, v_estado, v_total;
        EXIT WHEN c_oc_ativas%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE(v_regiao || ' (' || v_estado || '): ' || v_total || ' ocorrencias');
    END LOOP;
    DBMS_OUTPUT.PUT_LINE('Total de linhas: ' || c_oc_ativas%ROWCOUNT);
    CLOSE c_oc_ativas;
EXCEPTION
    WHEN OTHERS THEN
        IF c_oc_ativas%ISOPEN THEN CLOSE c_oc_ativas; END IF;
        DBMS_OUTPUT.PUT_LINE('Erro: ' || SQLERRM);
END;
/

-- CURSOR 2: Alertas críticos com temperatura acima de 80°C
DECLARE
    CURSOR c_alertas_criticos IS
        SELECT a.id_alerta, a.nr_temperatura, a.nr_fumaca, a.dt_deteccao
        FROM TB_ALERTA a
        WHERE a.tp_alerta = 'QUEIMADA'
        AND a.ds_nivel_risco = 'CRITICO'
        AND a.nr_temperatura > 80
        ORDER BY a.nr_temperatura DESC;

    v_rec c_alertas_criticos%ROWTYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== Alertas criticos acima de 80C ===');
    OPEN c_alertas_criticos;
    LOOP
        FETCH c_alertas_criticos INTO v_rec;
        EXIT WHEN c_alertas_criticos%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE(
            'Alerta #' || v_rec.id_alerta ||
            ' | Temp: ' || v_rec.nr_temperatura || 'C' ||
            ' | Fumaca: ' || v_rec.nr_fumaca || '%'
        );
    END LOOP;
    CLOSE c_alertas_criticos;
EXCEPTION
    WHEN OTHERS THEN
        IF c_alertas_criticos%ISOPEN THEN CLOSE c_alertas_criticos; END IF;
        DBMS_OUTPUT.PUT_LINE('Erro: ' || SQLERRM);
END;
/

-- CURSOR 3: Usuários com notificações não lidas
DECLARE
    CURSOR c_usuarios_pendentes IS
        SELECT u.nm_usuario, u.ds_email, COUNT(n.id_notificacao) total_pendente
        FROM TB_USUARIO u
        JOIN TB_NOTIFICACAO n ON u.id_usuario = n.id_usuario
        WHERE n.fl_lida = 'N'
        GROUP BY u.nm_usuario, u.ds_email
        ORDER BY total_pendente DESC;

    v_nome   VARCHAR2(100);
    v_email  VARCHAR2(150);
    v_total  NUMBER;
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== Usuarios com notificacoes pendentes ===');
    OPEN c_usuarios_pendentes;
    LOOP
        FETCH c_usuarios_pendentes INTO v_nome, v_email, v_total;
        EXIT WHEN c_usuarios_pendentes%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE(v_nome || ' - ' || v_email || ' | Pendentes: ' || v_total);
    END LOOP;
    CLOSE c_usuarios_pendentes;
EXCEPTION
    WHEN OTHERS THEN
        IF c_usuarios_pendentes%ISOPEN THEN CLOSE c_usuarios_pendentes; END IF;
        DBMS_OUTPUT.PUT_LINE('Erro: ' || SQLERRM);
END;
/

-- CURSOR 4: Satélites e quantas ocorrências cada um monitorou
DECLARE
    CURSOR c_sat_cobertura IS
        SELECT s.nm_satelite, s.nm_operadora, COUNT(os.id_ocorrencia) total_monitoradas
        FROM TB_SATELITE s
        LEFT JOIN TB_OCORRENCIA_SATELITE os ON s.id_satelite = os.id_satelite
        GROUP BY s.nm_satelite, s.nm_operadora
        ORDER BY total_monitoradas DESC;

    v_rec c_sat_cobertura%ROWTYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== Cobertura por satelite ===');
    OPEN c_sat_cobertura;
    LOOP
        FETCH c_sat_cobertura INTO v_rec;
        EXIT WHEN c_sat_cobertura%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE(v_rec.nm_satelite || ' (' || v_rec.nm_operadora || '): ' || v_rec.total_monitoradas || ' ocorrencias');
    END LOOP;
    CLOSE c_sat_cobertura;
EXCEPTION
    WHEN OTHERS THEN
        IF c_sat_cobertura%ISOPEN THEN CLOSE c_sat_cobertura; END IF;
        DBMS_OUTPUT.PUT_LINE('Erro: ' || SQLERRM);
END;
/

-- ============================================================
-- ESTRUTURAS DE REPETIÇÃO
-- ============================================================

-- LOOP 1: FOR - imprime as 5 regiões com mais ocorrências
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== Top 5 regioes por ocorrencias ===');
    FOR rec IN (
        SELECT r.nm_regiao, COUNT(o.id_ocorrencia) total
        FROM TB_REGIAO r
        LEFT JOIN TB_OCORRENCIA o ON r.id_regiao = o.id_regiao
        GROUP BY r.nm_regiao
        ORDER BY total DESC
        FETCH FIRST 5 ROWS ONLY
    ) LOOP
        DBMS_OUTPUT.PUT_LINE(rec.nm_regiao || ': ' || rec.total);
    END LOOP;
END;
/

-- LOOP 2: WHILE - incrementa contador até atingir total de alertas críticos
DECLARE
    v_contador  NUMBER := 1;
    v_total     NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_total FROM TB_ALERTA WHERE ds_nivel_risco = 'CRITICO';
    DBMS_OUTPUT.PUT_LINE('Total de alertas criticos: ' || v_total);
    WHILE v_contador <= v_total LOOP
        DBMS_OUTPUT.PUT_LINE('Processando alerta critico #' || v_contador);
        v_contador := v_contador + 1;
    END LOOP;
    DBMS_OUTPUT.PUT_LINE('Processamento concluido.');
END;
/

-- LOOP 3: LOOP EXIT WHEN - percorre IDs de ocorrências ativas
DECLARE
    v_id    NUMBER := 1;
    v_max   NUMBER;
    v_exist NUMBER;
BEGIN
    SELECT MAX(id_ocorrencia) INTO v_max FROM TB_OCORRENCIA WHERE ds_status = 'ATIVO';
    LOOP
        EXIT WHEN v_id > v_max;
        SELECT COUNT(*) INTO v_exist FROM TB_OCORRENCIA WHERE id_ocorrencia = v_id AND ds_status = 'ATIVO';
        IF v_exist > 0 THEN
            DBMS_OUTPUT.PUT_LINE('Ocorrencia ativa encontrada: #' || v_id);
        END IF;
        v_id := v_id + 1;
    END LOOP;
END;
/

-- LOOP 4: FOR numérico - gera relatório de temperatura por faixa
DECLARE
    v_total NUMBER;
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== Alertas por faixa de temperatura ===');
    FOR i IN 1..4 LOOP
        DECLARE
            v_min NUMBER := (i-1) * 25;
            v_max NUMBER := i * 25;
        BEGIN
            SELECT COUNT(*) INTO v_total
            FROM TB_ALERTA
            WHERE tp_alerta = 'QUEIMADA'
            AND nr_temperatura >= v_min
            AND nr_temperatura < v_max;
            DBMS_OUTPUT.PUT_LINE(v_min || 'C a ' || v_max || 'C: ' || v_total || ' alertas');
        END;
    END LOOP;
END;
/

-- ============================================================
-- PROCEDURE: Registra ocorrência completa
-- ============================================================
CREATE OR REPLACE PROCEDURE registrar_ocorrencia(
    p_id_regiao   IN NUMBER,
    p_tp_alerta   IN VARCHAR2,
    p_temperatura IN NUMBER DEFAULT NULL,
    p_fumaca      IN NUMBER DEFAULT NULL,
    p_area_ha     IN NUMBER DEFAULT NULL,
    p_cobertura   IN NUMBER DEFAULT NULL
) AS
    v_id_alerta   NUMBER;
    v_nivel_risco VARCHAR2(20);
BEGIN
    IF p_tp_alerta = 'QUEIMADA' THEN
        IF p_temperatura >= 80 THEN v_nivel_risco := 'CRITICO';
        ELSIF p_temperatura >= 60 THEN v_nivel_risco := 'MEDIO';
        ELSE v_nivel_risco := 'BAIXO';
        END IF;
    ELSE
        IF p_area_ha >= 1000 THEN v_nivel_risco := 'CRITICO';
        ELSIF p_area_ha >= 300 THEN v_nivel_risco := 'MEDIO';
        ELSE v_nivel_risco := 'BAIXO';
        END IF;
    END IF;

    INSERT INTO TB_ALERTA (tp_alerta, nr_temperatura, nr_fumaca, nr_area_ha, nr_cobertura, ds_nivel_risco)
    VALUES (p_tp_alerta, p_temperatura, p_fumaca, p_area_ha, p_cobertura, v_nivel_risco)
    RETURNING id_alerta INTO v_id_alerta;

    INSERT INTO TB_OCORRENCIA (id_regiao, id_alerta, ds_status)
    VALUES (p_id_regiao, v_id_alerta, 'ATIVO');

    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Ocorrencia registrada. Alerta #' || v_id_alerta || ' | Nivel: ' || v_nivel_risco);
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Erro ao registrar: ' || SQLERRM);
        RAISE;
END registrar_ocorrencia;
/

-- Teste da procedure
BEGIN
    registrar_ocorrencia(1, 'QUEIMADA', 85.5, 90.2);
    registrar_ocorrencia(2, 'DESMATAMENTO', NULL, NULL, 1500.0, 30.0);
END;
/

-- ============================================================
-- FUNCTION: Calcula nível de risco de uma região
-- ============================================================
CREATE OR REPLACE FUNCTION calcular_risco_regiao(
    p_id_regiao IN NUMBER
) RETURN VARCHAR2 AS
    v_total_criticos NUMBER;
    v_total_ativos   NUMBER;
    v_resultado      VARCHAR2(20);
BEGIN
    SELECT COUNT(*) INTO v_total_ativos
    FROM TB_OCORRENCIA o
    WHERE o.id_regiao = p_id_regiao AND o.ds_status = 'ATIVO';

    SELECT COUNT(*) INTO v_total_criticos
    FROM TB_OCORRENCIA o
    JOIN TB_ALERTA a ON o.id_alerta = a.id_alerta
    WHERE o.id_regiao = p_id_regiao
    AND a.ds_nivel_risco = 'CRITICO'
    AND o.ds_status = 'ATIVO';

    IF v_total_criticos >= 3 THEN
        v_resultado := 'CRITICO';
    ELSIF v_total_criticos >= 1 OR v_total_ativos >= 3 THEN
        v_resultado := 'MEDIO';
    ELSIF v_total_ativos >= 1 THEN
        v_resultado := 'BAIXO';
    ELSE
        v_resultado := 'SEGURO';
    END IF;

    RETURN v_resultado;
EXCEPTION
    WHEN OTHERS THEN
        RETURN 'ERRO';
END calcular_risco_regiao;
/

-- Teste da function
BEGIN
    DBMS_OUTPUT.PUT_LINE('Risco Pantanal Sul: ' || calcular_risco_regiao(1));
    DBMS_OUTPUT.PUT_LINE('Risco Amazonia Central: ' || calcular_risco_regiao(2));
END;
/

-- ============================================================
-- TRIGGER: Atualiza nível de risco ao inserir ocorrência crítica
-- ============================================================
CREATE OR REPLACE TRIGGER trg_alerta_critico
AFTER INSERT ON TB_OCORRENCIA
FOR EACH ROW
DECLARE
    v_nivel_risco TB_ALERTA.ds_nivel_risco%TYPE;
BEGIN
    SELECT ds_nivel_risco INTO v_nivel_risco
    FROM TB_ALERTA
    WHERE id_alerta = :NEW.id_alerta;

    IF v_nivel_risco = 'CRITICO' THEN
        INSERT INTO TB_NOTIFICACAO (id_usuario, id_ocorrencia, ds_mensagem, fl_lida)
        SELECT u.id_usuario, :NEW.id_ocorrencia,
               'ALERTA AUTOMATICO: Ocorrencia critica na sua regiao monitorada. ID: ' || :NEW.id_ocorrencia,
               'N'
        FROM TB_USUARIO u
        WHERE u.id_regiao = :NEW.id_regiao;

        DBMS_OUTPUT.PUT_LINE('Trigger: notificacoes automaticas geradas para ocorrencia #' || :NEW.id_ocorrencia);
    END IF;
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Erro no trigger: ' || SQLERRM);
END trg_alerta_critico;
/

-- ============================================================
-- PACKAGE: Agrupa todas as operações do SatAlert
-- ============================================================
CREATE OR REPLACE PACKAGE pkg_satalert AS
    PROCEDURE registrar_ocorrencia(
        p_id_regiao   IN NUMBER,
        p_tp_alerta   IN VARCHAR2,
        p_temperatura IN NUMBER DEFAULT NULL,
        p_fumaca      IN NUMBER DEFAULT NULL,
        p_area_ha     IN NUMBER DEFAULT NULL,
        p_cobertura   IN NUMBER DEFAULT NULL
    );
    FUNCTION calcular_risco_regiao(p_id_regiao IN NUMBER) RETURN VARCHAR2;
    PROCEDURE resolver_ocorrencia(p_id_ocorrencia IN NUMBER);
    PROCEDURE marcar_notificacao_lida(p_id_notificacao IN NUMBER);
END pkg_satalert;
/

CREATE OR REPLACE PACKAGE BODY pkg_satalert AS

    PROCEDURE registrar_ocorrencia(
        p_id_regiao   IN NUMBER,
        p_tp_alerta   IN VARCHAR2,
        p_temperatura IN NUMBER DEFAULT NULL,
        p_fumaca      IN NUMBER DEFAULT NULL,
        p_area_ha     IN NUMBER DEFAULT NULL,
        p_cobertura   IN NUMBER DEFAULT NULL
    ) AS
        v_id_alerta   NUMBER;
        v_nivel_risco VARCHAR2(20);
    BEGIN
        IF p_tp_alerta = 'QUEIMADA' THEN
            IF p_temperatura >= 80 THEN v_nivel_risco := 'CRITICO';
            ELSIF p_temperatura >= 60 THEN v_nivel_risco := 'MEDIO';
            ELSE v_nivel_risco := 'BAIXO';
            END IF;
        ELSE
            IF p_area_ha >= 1000 THEN v_nivel_risco := 'CRITICO';
            ELSIF p_area_ha >= 300 THEN v_nivel_risco := 'MEDIO';
            ELSE v_nivel_risco := 'BAIXO';
            END IF;
        END IF;

        INSERT INTO TB_ALERTA (tp_alerta, nr_temperatura, nr_fumaca, nr_area_ha, nr_cobertura, ds_nivel_risco)
        VALUES (p_tp_alerta, p_temperatura, p_fumaca, p_area_ha, p_cobertura, v_nivel_risco)
        RETURNING id_alerta INTO v_id_alerta;

        INSERT INTO TB_OCORRENCIA (id_regiao, id_alerta, ds_status)
        VALUES (p_id_regiao, v_id_alerta, 'ATIVO');

        COMMIT;
    END registrar_ocorrencia;

    FUNCTION calcular_risco_regiao(p_id_regiao IN NUMBER) RETURN VARCHAR2 AS
        v_criticos NUMBER;
        v_ativos   NUMBER;
    BEGIN
        SELECT COUNT(*) INTO v_ativos FROM TB_OCORRENCIA WHERE id_regiao = p_id_regiao AND ds_status = 'ATIVO';
        SELECT COUNT(*) INTO v_criticos
        FROM TB_OCORRENCIA o JOIN TB_ALERTA a ON o.id_alerta = a.id_alerta
        WHERE o.id_regiao = p_id_regiao AND a.ds_nivel_risco = 'CRITICO' AND o.ds_status = 'ATIVO';

        IF v_criticos >= 3 THEN RETURN 'CRITICO';
        ELSIF v_criticos >= 1 OR v_ativos >= 3 THEN RETURN 'MEDIO';
        ELSIF v_ativos >= 1 THEN RETURN 'BAIXO';
        ELSE RETURN 'SEGURO';
        END IF;
    END calcular_risco_regiao;

    PROCEDURE resolver_ocorrencia(p_id_ocorrencia IN NUMBER) AS
    BEGIN
        UPDATE TB_OCORRENCIA
        SET ds_status = 'RESOLVIDO', dt_resolucao = SYSDATE
        WHERE id_ocorrencia = p_id_ocorrencia AND ds_status = 'ATIVO';

        IF SQL%ROWCOUNT = 0 THEN
            DBMS_OUTPUT.PUT_LINE('Ocorrencia #' || p_id_ocorrencia || ' nao encontrada ou ja resolvida.');
        ELSE
            COMMIT;
            DBMS_OUTPUT.PUT_LINE('Ocorrencia #' || p_id_ocorrencia || ' resolvida com sucesso.');
        END IF;
    END resolver_ocorrencia;

    PROCEDURE marcar_notificacao_lida(p_id_notificacao IN NUMBER) AS
    BEGIN
        UPDATE TB_NOTIFICACAO SET fl_lida = 'S' WHERE id_notificacao = p_id_notificacao;
        COMMIT;
    END marcar_notificacao_lida;

END pkg_satalert;
/

-- Teste do package
BEGIN
    pkg_satalert.resolver_ocorrencia(2);
    pkg_satalert.marcar_notificacao_lida(1);
END;
/

-- ============================================================
-- MODELAGEM NoSQL (exemplo MongoDB)
-- ============================================================
-- Documento que representaria uma ocorrência completa no MongoDB,
-- ao invés de normalizada em 4 tabelas separadas:
--
-- {
--   "_id": "oc_001",
--   "status": "ATIVO",
--   "dt_ocorrencia": "2026-05-01T14:25:00Z",
--   "regiao": {
--     "nome": "Pantanal Sul",
--     "estado": "MT",
--     "bioma": "Pantanal",
--     "coordenadas": { "lat": -17.7256, "lng": -57.4312 }
--   },
--   "alerta": {
--     "tipo": "QUEIMADA",
--     "temperatura": 87.3,
--     "nivel_fumaca": 92.1,
--     "nivel_risco": "CRITICO"
--   },
--   "satelites": [
--     { "nome": "AQUA", "operadora": "NASA", "dt_passagem": "2026-05-01T14:00:00Z", "cobertura": 88.5 },
--     { "nome": "TERRA", "operadora": "NASA", "dt_passagem": "2026-05-01T14:22:00Z", "cobertura": 91.2 }
--   ],
--   "notificacoes_enviadas": 3
-- }

-- ============================================================
-- RELATÓRIOS SQL com JOIN
-- ============================================================

-- RELATÓRIO 1: Ocorrências por região com total e status
SELECT
    r.nm_regiao,
    r.ds_estado,
    r.ds_bioma,
    COUNT(o.id_ocorrencia)                              AS total_ocorrencias,
    SUM(CASE WHEN o.ds_status = 'ATIVO' THEN 1 ELSE 0 END) AS ativas,
    SUM(CASE WHEN o.ds_status = 'RESOLVIDO' THEN 1 ELSE 0 END) AS resolvidas
FROM TB_REGIAO r
LEFT JOIN TB_OCORRENCIA o ON r.id_regiao = o.id_regiao
GROUP BY r.nm_regiao, r.ds_estado, r.ds_bioma
ORDER BY total_ocorrencias DESC;

-- RELATÓRIO 2: Alertas com satélites que os detectaram
SELECT
    a.tp_alerta,
    a.ds_nivel_risco,
    a.nr_temperatura,
    s.nm_satelite,
    s.nm_operadora,
    os.dt_passagem,
    os.nr_cobertura
FROM TB_ALERTA a
JOIN TB_OCORRENCIA o       ON a.id_alerta = o.id_alerta
JOIN TB_OCORRENCIA_SATELITE os ON o.id_ocorrencia = os.id_ocorrencia
JOIN TB_SATELITE s         ON os.id_satelite = s.id_satelite
WHERE a.ds_nivel_risco = 'CRITICO'
ORDER BY os.dt_passagem DESC;

-- RELATÓRIO 3: Usuários com suas regiões e notificações pendentes
SELECT
    u.nm_usuario,
    u.ds_email,
    r.nm_regiao,
    COUNT(n.id_notificacao)                               AS total_notificacoes,
    SUM(CASE WHEN n.fl_lida = 'N' THEN 1 ELSE 0 END)    AS nao_lidas
FROM TB_USUARIO u
LEFT JOIN TB_REGIAO r         ON u.id_regiao = r.id_regiao
LEFT JOIN TB_NOTIFICACAO n    ON u.id_usuario = n.id_usuario
GROUP BY u.nm_usuario, u.ds_email, r.nm_regiao
ORDER BY nao_lidas DESC;

-- RELATÓRIO 4: Ranking de satélites por cobertura de ocorrências críticas
SELECT
    s.nm_satelite,
    s.nm_operadora,
    COUNT(os.id_ocorrencia)  AS total_monitoradas,
    AVG(os.nr_cobertura)     AS media_cobertura
FROM TB_SATELITE s
LEFT JOIN TB_OCORRENCIA_SATELITE os ON s.id_satelite = os.id_satelite
LEFT JOIN TB_OCORRENCIA o           ON os.id_ocorrencia = o.id_ocorrencia
LEFT JOIN TB_ALERTA a               ON o.id_alerta = a.id_alerta
GROUP BY s.nm_satelite, s.nm_operadora
ORDER BY total_monitoradas DESC;

-- RELATÓRIO 5: Histórico completo de ocorrências com tempo de resolução
SELECT
    o.id_ocorrencia,
    r.nm_regiao,
    a.tp_alerta,
    a.ds_nivel_risco,
    o.dt_ocorrencia,
    o.dt_resolucao,
    o.ds_status,
    CASE
        WHEN o.dt_resolucao IS NOT NULL
        THEN (o.dt_resolucao - o.dt_ocorrencia) || ' dias'
        ELSE 'Em aberto'
    END AS tempo_resolucao
FROM TB_OCORRENCIA o
JOIN TB_REGIAO r ON o.id_regiao = r.id_regiao
JOIN TB_ALERTA a ON o.id_alerta = a.id_alerta
ORDER BY o.dt_ocorrencia DESC;
