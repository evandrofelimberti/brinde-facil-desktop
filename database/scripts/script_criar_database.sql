CREATE TABLE IF NOT EXISTS funcionario (
  id        INTEGER PRIMARY KEY AUTOINCREMENT,
  nome      VARCHAR(100) NOT NULL,
  cpf       VARCHAR(14)  NOT NULL UNIQUE,
  email     VARCHAR(100) NOT NULL,
  criado_em DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS uniforme (
  id              INTEGER PRIMARY KEY AUTOINCREMENT,
  funcionario_id  INTEGER NOT NULL UNIQUE,
  tam_camiseta    VARCHAR(5)  NOT NULL,
  tam_calcado     INTEGER NOT NULL,
  criado_em       DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (funcionario_id) REFERENCES funcionario(id)
);

CREATE TABLE IF NOT EXISTS historico (
  id             INTEGER PRIMARY KEY AUTOINCREMENT,
  funcionario_id INTEGER NOT NULL,
  tabela_origem  VARCHAR(50) NOT NULL,
  operacao       VARCHAR(10) NOT NULL,
  dados_antigos  TEXT,
  dados_novos    TEXT,
  data_hora      DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (funcionario_id) REFERENCES funcionario(id)
);
