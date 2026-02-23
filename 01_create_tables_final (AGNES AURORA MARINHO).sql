create database CBS_DB;

use CBS_DB;

create table Agencias (
	id_agencia int primary key,
    nome varchar(100) not null,
    endereco varchar(100),
    cidade varchar(45),
    estado varchar(45),
    data_abertura date
);

create table TiposTransacao (
	id_tipo_transacao int primary key,
	nome_tipo varchar(45),
    natureza_transacao char(1)
);

create table Funcionarios (
	id_funcionario int primary key,
    id_agencia int,
    nome_completo varchar(100) not null,
    cargo varchar(45),
    data_contratacao date,
    email_funcional varchar(45) not null unique,
    salario decimal(10,2) check (salario > 0),
    foreign key (id_agencia) references Agencias(id_agencia)
);

create table Clientes (
	id_cliente int primary key,
    id_agencia int,
    nome_completo varchar(100) not null,
    cpf char(11) not null unique,
    data_nascimento date not null,
    email varchar(45) not null unique,
    telefone char(13),
    renda_mensal decimal(10,2),
    foreign key (id_agencia) references Agencias(id_agencia)
);

create table Contas (
	id_conta int primary key,
    id_agencia int,
    id_cliente int,
    numero_conta varchar(10) not null,
    digito_verificador char(1) not null,
    tipo_conta enum('Corrente', 'Poupança'),
    saldo decimal(10,2),
    limite_cheque_especial decimal(10,2),
    status enum('Ativa', 'Pendente', 'Bloqueada'),
    foreign key (id_agencia) references Agencias(id_agencia),
    foreign key (id_cliente) references Clientes(id_cliente)
);

create table Transacoes (
	id_transacao int primary key,
    id_tipo_transacao int,
    id_conta int,
    valor decimal(10,2), check (valor > 0),
    data_hora timestamp,
    descricao text,
    foreign key (id_tipo_transacao) references TiposTransacao(id_tipo_transacao),
    foreign key (id_conta) references Contas(id_conta)
);

create table Cartoes (
	id_cartao int primary key,
    id_conta int,
    numero_cartao varchar(20),
    bandeira varchar(45),
    data_validade date,
    limite_credito decimal(10,2),
    status_cartao enum('Ativo', 'Pendente', 'Bloqueado'),
    foreign key (id_conta) references Contas(id_conta)
);

create table Investimentos (
	id_investimento int primary key,
    id_conta int,
    nome_investimento varchar(45),
    tipo_investimento varchar(45),
    valor_aplicado decimal(15,2),
    data_aplicacao date,
    data_vencimento date check (data_vencimento > data_aplicacao),
    foreign key (id_conta) references Contas(id_conta)
);