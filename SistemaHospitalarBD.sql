create database if not exists sistema_hospitalar;

use sistema_hospitalar;

create table pessoa(
	CPF varchar(14) primary key,
	nome varchar(50) not null,
	data_nascimento date
);

insert into pessoa(CPF, nome, data_nascimento)
values ('11122233344', 'Daphne Peters', '2000-01-01'),
('22233344455', 'Nathaniel Venturelli', '1990-12-03'),
('33344455566', 'Ambar Benson', '1973-05-10'),
('44455566677', 'Irís Telles', '1997-11-07');

select * from pessoa;

create table endereco(
	ID_endereco int primary key auto_increment,
	rua varchar(255),
	cidade varchar(255),
	numero varchar(50),
	pessoa_CPF varchar(14),
	constraint endereco_pessoa_fk
	foreign key (pessoa_CPF) references pessoa(CPF)
);

insert into endereco(rua, cidade, numero, pessoa_CPF)
values ('Frederico Moura', 'Franca', '20', '11122233344'),
('Cristiano Olsen', 'Araçatuba', 'B12', '22233344455'),
('Paracatu', 'São Paulo', 'A02', '33344455566'),
('Rua das Fiandeiras', 'São Paulo', '16', '44455566677');

select * from endereco;

create table telefone(
	ID_telefone int primary key auto_increment,
	numero varchar(20),
	pessoa_CPF varchar(14),
	constraint telefone_pessoa_fk
	foreign key (pessoa_CPF) references pessoa(CPF)
);

insert into telefone(numero, pessoa_CPF)
values ('611112233344', '11122233344'),
('612223344455', '22233344455'),
('613334455566', '33344455566'),
('614445566677', '44455566677');

select * from telefone;

create table email(
	ID_email int primary key auto_increment,
	email varchar(255),
	pessoa_CPF varchar(14),
	constraint email_pessoa_fk
	foreign key (pessoa_CPF) references pessoa(CPF)
);

insert into email(email, pessoa_CPF)
values ('daphnep@gmail.com', '11122233344'),
('nathanielv@gmail.com', '22233344455'),
('ambarb@gmail.com', '33344455566'),
('irist@gmail.com', '44455566677');

select * from email;

create table paciente(
	ID_paciente int primary key auto_increment,
	convenio varchar(225),
	prioridade varchar(50),
	pessoa_CPF varchar(14),
	constraint paciente_pessoa_fk
	foreign key (pessoa_CPF) references pessoa(CPF)
);

insert into paciente(ID_paciente, convenio, prioridade, pessoa_CPF)
values (1, 'Bradesco Saúde', 'leve', '11122233344'),
(2, 'Unimed', 'Urgente', '22233344455');

select * from paciente;

create table medico(
	ID_medico int primary key auto_increment,
	especializacao varchar(255),
	disponibilidade varchar(50),
	pessoa_CPF varchar(14),
	constraint medico_pessoa_fk
	foreign key (pessoa_CPF) references pessoa(CPF)
);

insert into medico(ID_medico, especializacao, disponibilidade, pessoa_CPF)
values (3, 'Neurologia', 'Segundas e terças - manhã/tarde', '33344455566'),
(4, 'Oftamologia', 'Quintas e sextas - manhã/tarde', '44455566677');

select * from medico;

create table consulta(
	ID_consulta int primary key auto_increment,
	medico_ID int,
	constraint medico_consulta_fk
	foreign key (medico_ID) references medico(ID_medico),
	paciente_ID int,
	constraint paciente_consulta_fk
	foreign key (paciente_ID) references paciente(ID_paciente),
	horario_consulta time,
	dia_consulta date
);

insert into consulta(ID_consulta, medico_ID, paciente_ID, horario_consulta, dia_consulta)
values (1, 3, 1, '10:00', '2025-09-25'),
(2, 4, 2, '14:00', '2025-10-12');

select * from consulta;

create table acompanhante(
	ID_acompanhante int primary key auto_increment,
	consulta_ID int,
	constraint consulta_acompanhante_fk
	foreign key (consulta_ID) references consulta(ID_consulta),
	grau_parentesco varchar(30)
);

insert into acompanhante(ID_acompanhante, consulta_ID, grau_parentesco)
values (1, 1, 'mãe'),
(2, 2, 'avó');

select * from acompanhante;

create table quarto(
	ID_quarto int primary key auto_increment,
	capacidade int
);

insert into quarto(ID_quarto, capacidade)
values (1, 4),
(2, 6);

select * from quarto;

create table diagnostico(
	ID_diagnostico int primary key auto_increment,
	descricao varchar(255),
	CID varchar(30)
);

insert into diagnostico(ID_diagnostico, descricao, CID)
values (1, 'Anemia por deficiência de ferro', 'D50'),
(2, 'Neoplasia maligna dos brônquios e dos pulmões', 'C34'),
(3, 'Meningite Bacteriana Aguda', 'G00.9');

select * from diagnostico;

create table internacao(
	ID_internacao int primary key auto_increment,
	quarto_ID int,
	constraint quarto_internacao_fk
	foreign key (quarto_ID) references quarto(ID_quarto),
	paciente_ID int,
	constraint paciente_internacao_fk
	foreign key (paciente_ID) references paciente(ID_paciente),
	diagnostico_ID int,
	constraint diagnostico_internacao_fk
	foreign key (diagnostico_ID) references diagnostico(ID_diagnostico),
	data_entrada date,
	data_saida date
);

insert into internacao(ID_internacao, quarto_ID, paciente_ID, diagnostico_ID, data_entrada, data_saida)
values (1, 1, 2, 3, '2025-07-01', '2025-09-15');

select * from internacao;

create table medicamento(
	ID_medicamento int primary key auto_increment,
	nome_medicamento varchar(50),
	validade date
);

insert into medicamento(ID_medicamento, nome_medicamento, validade)
values (1, 'Neutrofer', '2027-01-01');

select * from medicamento;

create table prescricao(
	ID_diagnostico_medicamento int primary key auto_increment,
	dosagem varchar(25),
	frequencia varchar(25),
	duracao varchar(25),
	diagnostico_ID int,	
	constraint diagnostico_prescricao_fk
	foreign key (diagnostico_ID) references diagnostico(ID_diagnostico),
	medicamento_ID int,
	constraint medicamento_prescicao_fk
	foreign key (medicamento_ID) references medicamento(ID_medicamento)
);

insert into prescricao(ID_diagnostico_medicamento, dosagem, frequencia, duracao, diagnostico_ID, medicamento_ID)
values(1, '1 comprimido', '2 vezes na semana', '2 meses', 1, 1);

select * from prescricao;

update consulta
set horario_consulta = '21:00', dia_consulta = '2025-11-15'
where ID_consulta = 1;

select * from consulta;

update medico
set disponibilidade = 'Quartas - manhã'
where ID_medico = 4;

select * from medico;

update prescricao
set duracao = '3 meses'
where diagnostico_ID = 1;

select * from prescricao;

update internacao
set data_saida = '2025-09-21'
where paciente_ID = 2;

select * from internacao;