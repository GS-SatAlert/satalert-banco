-- ============================================================
-- SATALERT - Script DML
-- Carga de dados de teste (80+ registros)
-- Rodar DEPOIS do DDL
-- ============================================================

-- REGIOES (10 registros)
INSERT INTO TB_REGIAO (nm_regiao, ds_estado, nr_latitude, nr_longitude, ds_bioma) VALUES ('Pantanal Sul', 'MT', -17.7256, -57.4312, 'Pantanal');
INSERT INTO TB_REGIAO (nm_regiao, ds_estado, nr_latitude, nr_longitude, ds_bioma) VALUES ('Amazonia Central', 'AM', -3.4653, -62.2159, 'Amazonia');
INSERT INTO TB_REGIAO (nm_regiao, ds_estado, nr_latitude, nr_longitude, ds_bioma) VALUES ('Cerrado Goiano', 'GO', -15.7801, -47.9292, 'Cerrado');
INSERT INTO TB_REGIAO (nm_regiao, ds_estado, nr_latitude, nr_longitude, ds_bioma) VALUES ('Para Norte', 'PA', -1.4558, -48.5044, 'Amazonia');
INSERT INTO TB_REGIAO (nm_regiao, ds_estado, nr_latitude, nr_longitude, ds_bioma) VALUES ('Roraima Oeste', 'RR', 2.8199, -60.6732, 'Amazonia');
INSERT INTO TB_REGIAO (nm_regiao, ds_estado, nr_latitude, nr_longitude, ds_bioma) VALUES ('Mato Grosso Norte', 'MT', -11.8642, -55.4965, 'Cerrado');
INSERT INTO TB_REGIAO (nm_regiao, ds_estado, nr_latitude, nr_longitude, ds_bioma) VALUES ('Tocantins Central', 'TO', -10.1689, -48.3328, 'Cerrado');
INSERT INTO TB_REGIAO (nm_regiao, ds_estado, nr_latitude, nr_longitude, ds_bioma) VALUES ('Maranhao Sul', 'MA', -6.7362, -43.0169, 'Cerrado');
INSERT INTO TB_REGIAO (nm_regiao, ds_estado, nr_latitude, nr_longitude, ds_bioma) VALUES ('Rondonia Leste', 'RO', -10.7522, -62.0775, 'Amazonia');
INSERT INTO TB_REGIAO (nm_regiao, ds_estado, nr_latitude, nr_longitude, ds_bioma) VALUES ('Acre Sul', 'AC', -9.0238, -70.8120, 'Amazonia');

-- SATELITES (6 registros)
INSERT INTO TB_SATELITE (nm_satelite, ds_orbita, nm_operadora, nr_altitude, dt_lancamento) VALUES ('AQUA', 'LEO', 'NASA', 705, DATE '2002-05-04');
INSERT INTO TB_SATELITE (nm_satelite, ds_orbita, nm_operadora, nr_altitude, dt_lancamento) VALUES ('TERRA', 'LEO', 'NASA', 705, DATE '1999-12-18');
INSERT INTO TB_SATELITE (nm_satelite, ds_orbita, nm_operadora, nr_altitude, dt_lancamento) VALUES ('Sentinel-2A', 'LEO', 'ESA', 786, DATE '2015-06-23');
INSERT INTO TB_SATELITE (nm_satelite, ds_orbita, nm_operadora, nr_altitude, dt_lancamento) VALUES ('Sentinel-2B', 'LEO', 'ESA', 786, DATE '2017-03-07');
INSERT INTO TB_SATELITE (nm_satelite, ds_orbita, nm_operadora, nr_altitude, dt_lancamento) VALUES ('CBERS-4A', 'LEO', 'INPE', 628, DATE '2019-12-20');
INSERT INTO TB_SATELITE (nm_satelite, ds_orbita, nm_operadora, nr_altitude, dt_lancamento) VALUES ('Landsat-9', 'LEO', 'USGS', 705, DATE '2021-09-27');

-- ALERTAS - QUEIMADAS (20 registros)
INSERT INTO TB_ALERTA (tp_alerta, nr_temperatura, nr_fumaca, ds_nivel_risco, dt_deteccao) VALUES ('QUEIMADA', 87.3, 92.1, 'CRITICO', DATE '2026-05-01');
INSERT INTO TB_ALERTA (tp_alerta, nr_temperatura, nr_fumaca, ds_nivel_risco, dt_deteccao) VALUES ('QUEIMADA', 65.0, 71.5, 'MEDIO',  DATE '2026-05-02');
INSERT INTO TB_ALERTA (tp_alerta, nr_temperatura, nr_fumaca, ds_nivel_risco, dt_deteccao) VALUES ('QUEIMADA', 91.2, 95.0, 'CRITICO', DATE '2026-05-03');
INSERT INTO TB_ALERTA (tp_alerta, nr_temperatura, nr_fumaca, ds_nivel_risco, dt_deteccao) VALUES ('QUEIMADA', 43.1, 48.2, 'BAIXO',  DATE '2026-05-04');
INSERT INTO TB_ALERTA (tp_alerta, nr_temperatura, nr_fumaca, ds_nivel_risco, dt_deteccao) VALUES ('QUEIMADA', 78.9, 83.4, 'CRITICO', DATE '2026-05-05');
INSERT INTO TB_ALERTA (tp_alerta, nr_temperatura, nr_fumaca, ds_nivel_risco, dt_deteccao) VALUES ('QUEIMADA', 55.6, 60.0, 'MEDIO',  DATE '2026-05-06');
INSERT INTO TB_ALERTA (tp_alerta, nr_temperatura, nr_fumaca, ds_nivel_risco, dt_deteccao) VALUES ('QUEIMADA', 39.4, 42.7, 'BAIXO',  DATE '2026-05-07');
INSERT INTO TB_ALERTA (tp_alerta, nr_temperatura, nr_fumaca, ds_nivel_risco, dt_deteccao) VALUES ('QUEIMADA', 82.1, 88.9, 'CRITICO', DATE '2026-05-08');
INSERT INTO TB_ALERTA (tp_alerta, nr_temperatura, nr_fumaca, ds_nivel_risco, dt_deteccao) VALUES ('QUEIMADA', 61.3, 67.2, 'MEDIO',  DATE '2026-05-09');
INSERT INTO TB_ALERTA (tp_alerta, nr_temperatura, nr_fumaca, ds_nivel_risco, dt_deteccao) VALUES ('QUEIMADA', 74.8, 79.5, 'CRITICO', DATE '2026-05-10');
INSERT INTO TB_ALERTA (tp_alerta, nr_temperatura, nr_fumaca, ds_nivel_risco, dt_deteccao) VALUES ('QUEIMADA', 48.2, 52.1, 'BAIXO',  DATE '2026-05-11');
INSERT INTO TB_ALERTA (tp_alerta, nr_temperatura, nr_fumaca, ds_nivel_risco, dt_deteccao) VALUES ('QUEIMADA', 93.5, 97.2, 'CRITICO', DATE '2026-05-12');
INSERT INTO TB_ALERTA (tp_alerta, nr_temperatura, nr_fumaca, ds_nivel_risco, dt_deteccao) VALUES ('QUEIMADA', 57.0, 62.3, 'MEDIO',  DATE '2026-05-13');
INSERT INTO TB_ALERTA (tp_alerta, nr_temperatura, nr_fumaca, ds_nivel_risco, dt_deteccao) VALUES ('QUEIMADA', 44.5, 49.0, 'BAIXO',  DATE '2026-05-14');
INSERT INTO TB_ALERTA (tp_alerta, nr_temperatura, nr_fumaca, ds_nivel_risco, dt_deteccao) VALUES ('QUEIMADA', 86.7, 91.0, 'CRITICO', DATE '2026-05-15');
INSERT INTO TB_ALERTA (tp_alerta, nr_temperatura, nr_fumaca, ds_nivel_risco, dt_deteccao) VALUES ('QUEIMADA', 70.2, 75.8, 'MEDIO',  DATE '2026-05-16');
INSERT INTO TB_ALERTA (tp_alerta, nr_temperatura, nr_fumaca, ds_nivel_risco, dt_deteccao) VALUES ('QUEIMADA', 38.9, 41.5, 'BAIXO',  DATE '2026-05-17');
INSERT INTO TB_ALERTA (tp_alerta, nr_temperatura, nr_fumaca, ds_nivel_risco, dt_deteccao) VALUES ('QUEIMADA', 89.4, 94.3, 'CRITICO', DATE '2026-05-18');
INSERT INTO TB_ALERTA (tp_alerta, nr_temperatura, nr_fumaca, ds_nivel_risco, dt_deteccao) VALUES ('QUEIMADA', 63.1, 68.9, 'MEDIO',  DATE '2026-05-19');
INSERT INTO TB_ALERTA (tp_alerta, nr_temperatura, nr_fumaca, ds_nivel_risco, dt_deteccao) VALUES ('QUEIMADA', 77.5, 82.0, 'CRITICO', DATE '2026-05-20');

-- ALERTAS - DESMATAMENTO (10 registros)
INSERT INTO TB_ALERTA (tp_alerta, nr_area_ha, nr_cobertura, ds_nivel_risco, dt_deteccao) VALUES ('DESMATAMENTO', 1250.5, 35.2, 'CRITICO', DATE '2026-05-01');
INSERT INTO TB_ALERTA (tp_alerta, nr_area_ha, nr_cobertura, ds_nivel_risco, dt_deteccao) VALUES ('DESMATAMENTO', 430.2, 62.1, 'MEDIO',  DATE '2026-05-03');
INSERT INTO TB_ALERTA (tp_alerta, nr_area_ha, nr_cobertura, ds_nivel_risco, dt_deteccao) VALUES ('DESMATAMENTO', 80.0,  78.5, 'BAIXO',  DATE '2026-05-05');
INSERT INTO TB_ALERTA (tp_alerta, nr_area_ha, nr_cobertura, ds_nivel_risco, dt_deteccao) VALUES ('DESMATAMENTO', 2100.0, 22.0, 'CRITICO', DATE '2026-05-07');
INSERT INTO TB_ALERTA (tp_alerta, nr_area_ha, nr_cobertura, ds_nivel_risco, dt_deteccao) VALUES ('DESMATAMENTO', 670.8, 55.3, 'MEDIO',  DATE '2026-05-09');
INSERT INTO TB_ALERTA (tp_alerta, nr_area_ha, nr_cobertura, ds_nivel_risco, dt_deteccao) VALUES ('DESMATAMENTO', 115.4, 71.0, 'BAIXO',  DATE '2026-05-11');
INSERT INTO TB_ALERTA (tp_alerta, nr_area_ha, nr_cobertura, ds_nivel_risco, dt_deteccao) VALUES ('DESMATAMENTO', 1890.3, 28.7, 'CRITICO', DATE '2026-05-13');
INSERT INTO TB_ALERTA (tp_alerta, nr_area_ha, nr_cobertura, ds_nivel_risco, dt_deteccao) VALUES ('DESMATAMENTO', 540.0, 59.4, 'MEDIO',  DATE '2026-05-15');
INSERT INTO TB_ALERTA (tp_alerta, nr_area_ha, nr_cobertura, ds_nivel_risco, dt_deteccao) VALUES ('DESMATAMENTO', 95.2,  75.8, 'BAIXO',  DATE '2026-05-17');
INSERT INTO TB_ALERTA (tp_alerta, nr_area_ha, nr_cobertura, ds_nivel_risco, dt_deteccao) VALUES ('DESMATAMENTO', 3200.0, 18.2, 'CRITICO', DATE '2026-05-19');

-- OCORRENCIAS (20 registros)
INSERT INTO TB_OCORRENCIA (id_regiao, id_alerta, ds_status, dt_ocorrencia) VALUES (1,  1,  'ATIVO',       DATE '2026-05-01');
INSERT INTO TB_OCORRENCIA (id_regiao, id_alerta, ds_status, dt_ocorrencia) VALUES (2,  2,  'RESOLVIDO',   DATE '2026-05-02');
INSERT INTO TB_OCORRENCIA (id_regiao, id_alerta, ds_status, dt_ocorrencia) VALUES (3,  3,  'ATIVO',       DATE '2026-05-03');
INSERT INTO TB_OCORRENCIA (id_regiao, id_alerta, ds_status, dt_ocorrencia) VALUES (4,  4,  'MONITORANDO', DATE '2026-05-04');
INSERT INTO TB_OCORRENCIA (id_regiao, id_alerta, ds_status, dt_ocorrencia) VALUES (5,  5,  'ATIVO',       DATE '2026-05-05');
INSERT INTO TB_OCORRENCIA (id_regiao, id_alerta, ds_status, dt_ocorrencia) VALUES (1,  21, 'ATIVO',       DATE '2026-05-01');
INSERT INTO TB_OCORRENCIA (id_regiao, id_alerta, ds_status, dt_ocorrencia) VALUES (2,  22, 'MONITORANDO', DATE '2026-05-03');
INSERT INTO TB_OCORRENCIA (id_regiao, id_alerta, ds_status, dt_ocorrencia) VALUES (6,  6,  'RESOLVIDO',   DATE '2026-05-06');
INSERT INTO TB_OCORRENCIA (id_regiao, id_alerta, ds_status, dt_ocorrencia) VALUES (7,  7,  'BAIXO',       DATE '2026-05-07');
INSERT INTO TB_OCORRENCIA (id_regiao, id_alerta, ds_status, dt_ocorrencia) VALUES (8,  8,  'ATIVO',       DATE '2026-05-08');
INSERT INTO TB_OCORRENCIA (id_regiao, id_alerta, ds_status, dt_ocorrencia) VALUES (9,  9,  'MONITORANDO', DATE '2026-05-09');
INSERT INTO TB_OCORRENCIA (id_regiao, id_alerta, ds_status, dt_ocorrencia) VALUES (10, 10, 'ATIVO',       DATE '2026-05-10');
INSERT INTO TB_OCORRENCIA (id_regiao, id_alerta, ds_status, dt_ocorrencia) VALUES (3,  23, 'ATIVO',       DATE '2026-05-05');
INSERT INTO TB_OCORRENCIA (id_regiao, id_alerta, ds_status, dt_ocorrencia) VALUES (4,  24, 'CRITICO',     DATE '2026-05-07');
INSERT INTO TB_OCORRENCIA (id_regiao, id_alerta, ds_status, dt_ocorrencia) VALUES (5,  11, 'RESOLVIDO',   DATE '2026-05-11');
INSERT INTO TB_OCORRENCIA (id_regiao, id_alerta, ds_status, dt_ocorrencia) VALUES (6,  12, 'ATIVO',       DATE '2026-05-12');
INSERT INTO TB_OCORRENCIA (id_regiao, id_alerta, ds_status, dt_ocorrencia) VALUES (7,  25, 'MONITORANDO', DATE '2026-05-09');
INSERT INTO TB_OCORRENCIA (id_regiao, id_alerta, ds_status, dt_ocorrencia) VALUES (8,  13, 'ATIVO',       DATE '2026-05-13');
INSERT INTO TB_OCORRENCIA (id_regiao, id_alerta, ds_status, dt_ocorrencia) VALUES (9,  14, 'RESOLVIDO',   DATE '2026-05-14');
INSERT INTO TB_OCORRENCIA (id_regiao, id_alerta, ds_status, dt_ocorrencia) VALUES (10, 15, 'ATIVO',       DATE '2026-05-15');

-- OCORRENCIA_SATELITE (20 registros — relacionamento N:N com chave composta)
INSERT INTO TB_OCORRENCIA_SATELITE VALUES (1,  1, DATE '2026-05-01', 88.5);
INSERT INTO TB_OCORRENCIA_SATELITE VALUES (1,  2, DATE '2026-05-01', 91.2);
INSERT INTO TB_OCORRENCIA_SATELITE VALUES (2,  3, DATE '2026-05-02', 76.3);
INSERT INTO TB_OCORRENCIA_SATELITE VALUES (3,  1, DATE '2026-05-03', 82.0);
INSERT INTO TB_OCORRENCIA_SATELITE VALUES (3,  4, DATE '2026-05-03', 79.4);
INSERT INTO TB_OCORRENCIA_SATELITE VALUES (4,  5, DATE '2026-05-04', 65.1);
INSERT INTO TB_OCORRENCIA_SATELITE VALUES (5,  2, DATE '2026-05-05', 90.0);
INSERT INTO TB_OCORRENCIA_SATELITE VALUES (5,  6, DATE '2026-05-05', 87.3);
INSERT INTO TB_OCORRENCIA_SATELITE VALUES (6,  1, DATE '2026-05-01', 93.2);
INSERT INTO TB_OCORRENCIA_SATELITE VALUES (7,  3, DATE '2026-05-03', 71.8);
INSERT INTO TB_OCORRENCIA_SATELITE VALUES (8,  4, DATE '2026-05-06', 68.5);
INSERT INTO TB_OCORRENCIA_SATELITE VALUES (9,  5, DATE '2026-05-07', 74.2);
INSERT INTO TB_OCORRENCIA_SATELITE VALUES (10, 6, DATE '2026-05-08', 85.9);
INSERT INTO TB_OCORRENCIA_SATELITE VALUES (11, 1, DATE '2026-05-09', 78.3);
INSERT INTO TB_OCORRENCIA_SATELITE VALUES (12, 2, DATE '2026-05-10', 92.1);
INSERT INTO TB_OCORRENCIA_SATELITE VALUES (13, 3, DATE '2026-05-05', 80.7);
INSERT INTO TB_OCORRENCIA_SATELITE VALUES (14, 4, DATE '2026-05-07', 88.4);
INSERT INTO TB_OCORRENCIA_SATELITE VALUES (15, 5, DATE '2026-05-11', 66.2);
INSERT INTO TB_OCORRENCIA_SATELITE VALUES (16, 6, DATE '2026-05-12', 73.9);
INSERT INTO TB_OCORRENCIA_SATELITE VALUES (17, 1, DATE '2026-05-09', 84.6);

-- USUARIOS (10 registros)
INSERT INTO TB_USUARIO (nm_usuario, ds_email, ds_telefone, id_regiao) VALUES ('Carlos Souza',   'carlos@satalert.com',  '11999990001', 1);
INSERT INTO TB_USUARIO (nm_usuario, ds_email, ds_telefone, id_regiao) VALUES ('Ana Lima',       'ana@satalert.com',     '11999990002', 2);
INSERT INTO TB_USUARIO (nm_usuario, ds_email, ds_telefone, id_regiao) VALUES ('Bruno Ferreira', 'bruno@satalert.com',   '11999990003', 3);
INSERT INTO TB_USUARIO (nm_usuario, ds_email, ds_telefone, id_regiao) VALUES ('Fernanda Costa', 'fernanda@satalert.com','11999990004', 4);
INSERT INTO TB_USUARIO (nm_usuario, ds_email, ds_telefone, id_regiao) VALUES ('Marcos Rocha',   'marcos@satalert.com',  '11999990005', 5);
INSERT INTO TB_USUARIO (nm_usuario, ds_email, ds_telefone, id_regiao) VALUES ('Julia Alves',    'julia@satalert.com',   '11999990006', 1);
INSERT INTO TB_USUARIO (nm_usuario, ds_email, ds_telefone, id_regiao) VALUES ('Pedro Nunes',    'pedro@satalert.com',   '11999990007', 2);
INSERT INTO TB_USUARIO (nm_usuario, ds_email, ds_telefone, id_regiao) VALUES ('Tatiane Melo',   'tatiane@satalert.com', '11999990008', 6);
INSERT INTO TB_USUARIO (nm_usuario, ds_email, ds_telefone, id_regiao) VALUES ('Rafael Borges',  'rafael@satalert.com',  '11999990009', 7);
INSERT INTO TB_USUARIO (nm_usuario, ds_email, ds_telefone, id_regiao) VALUES ('Camila Torres',  'camila@satalert.com',  '11999990010', 8);

-- NOTIFICACOES (10 registros)
INSERT INTO TB_NOTIFICACAO (id_usuario, id_ocorrencia, ds_mensagem, fl_lida) VALUES (1, 1,  'Alerta critico de queimada no Pantanal Sul. Temperatura: 87.3C', 'N');
INSERT INTO TB_NOTIFICACAO (id_usuario, id_ocorrencia, ds_mensagem, fl_lida) VALUES (2, 3,  'Queimada detectada no Cerrado Goiano. Nivel: CRITICO', 'N');
INSERT INTO TB_NOTIFICACAO (id_usuario, id_ocorrencia, ds_mensagem, fl_lida) VALUES (3, 5,  'Alerta de queimada em Roraima Oeste confirmado por satelite', 'S');
INSERT INTO TB_NOTIFICACAO (id_usuario, id_ocorrencia, ds_mensagem, fl_lida) VALUES (4, 6,  'Desmatamento critico detectado no Pantanal: 1250 hectares', 'N');
INSERT INTO TB_NOTIFICACAO (id_usuario, id_ocorrencia, ds_mensagem, fl_lida) VALUES (5, 7,  'Desmatamento em monitoramento na Amazonia Central', 'S');
INSERT INTO TB_NOTIFICACAO (id_usuario, id_ocorrencia, ds_mensagem, fl_lida) VALUES (6, 1,  'Sua regiao de interesse esta em alerta critico', 'N');
INSERT INTO TB_NOTIFICACAO (id_usuario, id_ocorrencia, ds_mensagem, fl_lida) VALUES (7, 10, 'Alerta de queimada no Mato Grosso Norte detectado', 'N');
INSERT INTO TB_NOTIFICACAO (id_usuario, id_ocorrencia, ds_mensagem, fl_lida) VALUES (8, 12, 'Queimada ativa em Tocantins Central. Status: ATIVO', 'S');
INSERT INTO TB_NOTIFICACAO (id_usuario, id_ocorrencia, ds_mensagem, fl_lida) VALUES (9, 16, 'Novo alerta registrado na sua regiao monitorada', 'N');
INSERT INTO TB_NOTIFICACAO (id_usuario, id_ocorrencia, ds_mensagem, fl_lida) VALUES (10,18, 'Queimada detectada no Maranhao Sul. Nivel: ATIVO', 'N');

COMMIT;
