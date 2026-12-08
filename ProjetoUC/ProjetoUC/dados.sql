/*DB e tabela instituição*/
CREATE DATABASE sistema_ambiental;
USE sistema_ambiental;
CREATE TABLE instituicao (
id_inst INT AUTO_INCREMENT PRIMARY KEY,
nome_inst VARCHAR(100) NOT NULL,
estado CHAR(2) NOT NULL,
esfera VARCHAR(10) NOT NULL
);

/*tabela município*/
CREATE TABLE municipio (
id_municipio INT AUTO_INCREMENT PRIMARY KEY,
nome_municipio VARCHAR(100) NOT NULL
);

/*tabela UCs*/
CREATE TABLE unidade_conservacao (
id_unidade INT AUTO_INCREMENT PRIMARY KEY,
nome_unidade VARCHAR(100) NOT NULL,
data_criacao DATE NOT NULL,
descricao TEXT NOT NULL,
imagem VARCHAR(255) NOT NULL,
inst_id INT NOT NULL,
FOREIGN KEY (inst_id) REFERENCES instituicao(id_inst)
);

/*tabela associativa*/
CREATE TABLE unidade_municipio (
id_unidade INT,
id_municipio INT,
PRIMARY KEY (id_unidade, id_municipio),
FOREIGN KEY (id_unidade) REFERENCES unidade_conservacao(id_unidade),
FOREIGN KEY (id_municipio) REFERENCES municipio(id_municipio)
);
use sistema_ambiental;

/*tabela comunicação*/
CREATE TABLE comunicacao (
id_comunicacao INT AUTO_INCREMENT PRIMARY KEY,
titulo VARCHAR(100) NOT NULL,
descricao TEXT NOT NULL,
data_hora DATETIME NOT NULL,
email_comunicante VARCHAR(100) NOT NULL,
uc_ref INT NOT NULL,
status_msg INT NOT NULL DEFAULT 0,

FOREIGN KEY (uc_ref) REFERENCES unidade_conservacao (id_unidade),

CHECK (status_msg IN (0,1)) 	
);

/*valores*/
INSERT INTO instituicao(nome_inst, estado, esfera)
VALUES
('IMA - Instituto do Meio Ambiente de Santa Catarina', 'SC', 'estadual'),
('IAT - Instituto Água e Terra', 'PR', 'estadual'),
('FEPAM - Fundação Estadual de Proteção Ambiental', 'RS', 'estadual'),
('SEPAM - Secretaria de Estado do Desenvolvimento Ambiental', 'RO', 'estadual'),
('ICMBio - Instituto Chico Mendes de Conservação da Biodiversidade', 'DF', 'federal'),
('FLORAM - Fundação Municipal do Meio Ambiente', 'SC', 'municipal'),
('FMADS - Fundação Municipal do Meio Ambiente e Desenvolvimento Sustentável', 'SC', 'municipal');

INSERT INTO unidade_conservacao(nome_unidade, data_criacao, descricao, imagem, inst_id)
VALUES
('Parque Estadual do Rio Vermelho', '2007-05-24', 'O Parque Estadual do Rio Vermelho (PAERVE) visa conservar amostras de Floresta Ombrófila Densa (Floresta Atlântica), das Formações Pioneiras (Vegetação de Restinga) e da fauna associada do domínio da Mata Atlântica, manter o equilíbrio do complexo hídrico da região, além de propiciar ações ordenadas de recuperação de seus ecossistemas alterados e proporcionar a realização de pesquisas científicas e a visitação pública com o desenvolvimento de atividades de educação e interpretação ambientais, de recreação em contato com a natureza e de turismo ecológico.', 'imagens/rio-vermelho.png', 1),
('Parque Estadual da Serra do Tabuleiro', '1975-11-01', 'Criado em 1975, com base nos estudos dos botânicos Pe. Raulino Reitz e Roberto Miguel Klein, com o objetivo de proteger a rica biodiversidade da região e os mananciais hídricos que abastecem as cidades da Grande Florianópolis e do Sul do Estado.', 'imagens/serra-do-tabuleiro.png', 1),
('Parque Estadual do Guartelá', '1992-03-27', 'A unidade tem como objetivo proteger a biodiversidade regional, preservando as espécies de fauna e flora, buscando erradicações de espécies exóticas e invasoras, controlar erosões, conservar os mananciais de águas e os demais recursos ambientais, além de realizar atividades educacionais, recreativas, científicas, com parcerias com voluntários, escolas, universidades e outros institutos de pesquisa', 'imagens/canion-guartela.png', 2),
('Área de Proteção Ambiental Rota do Sol', '1997-04-11', 'Uma das suas principais funções é servir de zona de amortecimento para a Estação Ecológica Estadual Aratinga e de corredor ecológico entre o Parque Nacional da Serra Geral e a Reserva Biológica da Serra Geral. Os objetivos da APA Rota do Sol são a proteção dos recursos hídricos, principalmente as nascentes dos rios Tainhas e Três Forquilhas; a recuperação das florestas e a conservação das áreas de campos, da fauna silvestre, do conjunto paisagístico e da cultura regional.', 'imagens/rota-do-sol.png', 3),
('Parque Estadual Serra dos Reis', '1995-08-08', 'O PES é de grande importância por manter e preservar os biomas e ecossistemas da Amazônia - Floresta Ombrófila Aberta Submontana.', 'imagens/serra-dos-reis.png', 4),
('Parque Municipal Natural da Lagoinha do Leste', '1992-01-07', 'é um santuário ecológico de 920 hectares que protege praias, costões, lagoa e Mata Atlântica', 'imagens/parque-lagoinha.png', 5),
('Parque Nacional do Iguaçu', '1939-01-10', 'Administrado pelo ICMBio, seu objetivo básico é preservar ecossistemas de grande relevância ecológica e beleza cênica, permitindo apenas o uso indireto dos recursos naturais', 'imagens/parque-iguacu.png', 6);

/*municípios*/
USE sistema_ambiental;
INSERT INTO municipio(nome_municipio)
VALUES
('Florianópolis'), ('Palhoça'), ('Santo Amaro da Imperatriz'), ('Águas Mornas'), ('São Bonifácio'), ('São Martinho'), ('Imaruí'), ('Paulo Lopes'), ('Garopaba'), ('Tibagi'), ('São Francisco de Paula'), ('Cambará do Sul'),  ('Itati'), ('Maquiné'), ('Três Forquilhas'), ('Costa Marques'), ('São Francisco do Guaporé'), ('Céu Azul'), ('Foz do Iguaçu'), ('Santa Terezinha de Itaipu'), ('São Miguel do Iguaçu'), ('Medianeira'), ('Serranópolis do Iguaçu'), ('Matelândia'), ('Ramilândia'), ('Santa Lúcia'), ('Capitão Leônidas Marques'), ('Capanema'), ('Diamante dOeste'), ('Santa Tereza do Oeste'), ('Lindoeste');
USE sistema_ambiental;
INSERT INTO unidade_municipio(id_unidade, id_municipio)
VALUES
/*Parque Estadual do Rio Vermelho*/
(1,1),
/*Parque Estadual da Serra do Tabuleiro*/
(2,2),(2,3),(2,4),(2,5),(2,6),(2,7),(2,8),(2,9),
/*Parque Estadual do Guartelá*/
(3,10),
/*Área de Proteção Ambiental Rota do Sol*/
(4,11),(4,12),(4,13),(4,14),(4,15),
/*Parque Estadual Serra dos Reis*/
(5,16),(5,17),
/*Parque Municipal Natural da Lagoinha do Leste*/
(6,1),
/*Parque Nacional do Iguaçu*/
(7,18), (7,19), (7,20),(7,21),(7,22),(7,23),(7,24),(7,25),(7,26),(7,27),(7,28),(7,29),(7,30),(7,31);

/*comunicação*/
INSERT INTO comunicacao
(titulo, descricao, data_hora, email_comunicante, uc_ref, status_msg)

VALUES

('Descarte irregular de lixo',
'Foram encontrados resíduos plásticos próximos à trilha principal do parque.',
'2026-05-23 09:15:00',
'visitante1@email.com',
1,
0),

('Sinalização danificada',
'Algumas placas informativas da trilha ecológica estão quebradas.',
'2026-05-23 10:40:00',
'ecoturismo@email.com',
2,
1),

('Presença de fumaça em área de vegetação',
'Foi observada fumaça próxima à área de mata durante a visitação.',
'2026-05-23 11:20:00',
'monitoramento@email.com',
3,
0),

('Trilha com erosão',
'Parte da trilha apresenta erosão causada pelas chuvas recentes.',
'2026-05-23 12:05:00',
'trilhas@email.com',
4,
1),

('Avistamento de animal ferido',
'Um animal silvestre aparentava estar machucado próximo à entrada da unidade.',
'2026-05-23 13:30:00',
'fauna@email.com',
5,
0),

('Necessidade de manutenção',
'Foi identificada necessidade de manutenção em estruturas de apoio aos visitantes.',
'2026-05-23 14:10:00',
'visitante2@email.com',
6,
1),

('Movimentação irregular de visitantes',
'Foi observada circulação de pessoas fora das áreas permitidas da unidade.',
'2026-05-23 15:45:00',
'fiscalizacao@email.com',
7,
0);

