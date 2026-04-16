# Sistema de Gerenciamento de Chamados para Condomínio

Este projeto foi desenvolvido como solução para o desafio técnico descrito no documento fornecido , com o objetivo de criar um sistema de gerenciamento de chamados para condomínios.

A aplicação permite o gerenciamento de:

* Estrutura do condomínio (blocos, andares e unidades)
* Usuários (administradores, colaboradores e moradores)
* Chamados (criação, acompanhamento e finalização)
* Anexos e Comentários em chamados 

### Tecnologias Utilizadas

* **Backend / Frontend:** Ruby on Rails (MVC)
* **Banco de dados:** PostgreSQL
* **Autenticação:** Devise
* **Upload de arquivos:** Active Storage
* **Containerização:** Docker + Docker Compose
* **Deploy:** Render e Neon (PostgreSQL)


# Como Executar o Projeto

Este projeto pode ser executado de duas formas:

- [Execução manual ](#execução-manual)
- [Execução com Docker](#execução-com-docker) 

## Execução Manual

### Pré-requisitos:

Certifique-se de ter instalado:

- Ruby 3.4.3 
- Rails
- PostgreSQL v16
- Bundler

### Clonar o repositório

```bash
git clone https://github.com/BernardoVieira1/chamadosCondominio

cd chamadosCondominio
```
### Instalar dependências

```bash
bundle install
```

### Configurar as variavis de ambiente

```bash
cp .env.example .env
```
Edite o arquivo `.env` com as variaveis necessárias

### Configurar banco de dados
Criar, migrar e popular o banco:
```bash
rails db:create 
rails db:migrate 
rails db:seed
```

### Executar servidor
Criar, migrar e popular o banco:
```bash
rails server
```

## Execução com Docker

### Clonar o repositório

```bash
git clone https://github.com/BernardoVieira1/chamadosCondominio

cd chamadosCondominio
```

### Configurar as variavis de ambiente

```bash
cp .env.example .env
```
Edite o arquivo `.env` com as variaveis necessárias

### Subir a aplicação

```bash
docker compose up
```

# Acesso ao sistema

Após executar o sistema ele estará disponivel em:

```
http://localhost:3000
```
Ou caso queira, pode acessar o sistema de forma online(Render):
```
https://chamadoscondominio.onrender.com
```
> Observação: a plataforma Render pode entrar em modo de hibernação. Caso o sistema não carregue imediatamente, aguarde até que o serviço seja iniciado novamente.
Ambos podem ser acessados com essas credenciais padrões:
- email: admin@gmail.com
- senha: 123456

# Banco de dados

Como pré-requisito foi ultilizado o **postgreSQL** e as **migrations do Rails** que são executadas automaticamente durante o setup do container, garantindo a criação do banco do zero.
Foi ultlizado o Active storage que cria tabelas no banco para salvar as referencias 
### Diagrama
[imagem ERD]














# Tipos de Usuários

O sistema possui três perfis principais:

### Administrador

Responsável pela gestão completa do sistema:

* Cadastro de blocos
* Cadastro de usuários
* Vinculação de moradores às unidades
* Cadastro de tipos de chamados com tempo para resolução
* Cadastro de status dos chamados 
* Gerenciamento geral dos chamados
* Comentar em chamados

### Colaborador

Responsável pela operação dos chamados:

* Visualização de chamados com base no tipo
* Comentar em chamados com base no tipo
* Aplicação de filtros
* Atualização de status até a finalização

### Morador

Usuário final do sistema:

* Abertura de chamados
* Visualizar unidadea vinculadas
* Inclusão de descrição e anexos
* Comentários em chamados próprios


# Estrutura do Condomínio

O sistema permite o cadastro de blocos com:

* Identificação do bloco
* Quantidade de andares
* Número de apartamentos por andar

A partir dessas informações:

* As **unidades são geradas automaticamente**
* Seguem um padrão identificável (bloco + andar + número)

### Gestão de Usuários

* Cadastro de usuários
* Definição de perfis (admin, colaborador, morador)
* Associação de moradores a unidades

### Gestão de Chamados

* Criação de chamados por moradores
* Definição de:
  
  * Tipo
  * Descrição
  * Unidade
  * Anexos
* Status inicial automático
* Atualização de status por administradores e colaboradores
* Registro de data de finalização

### Tipos de Chamados

* Cadastro com:

  * Título
  * SLA (tempo máximo de resolução **em horas**)

### Status dos Chamados

* Cadastro de diferentes status
* Definição de status padrão ou conclusão
* Controle de fluxo do chamado

### Comentários

* Adição de comentários em chamados
* Histórico completo de interações
* Regras de acesso:

    * Moradores → apenas seus chamados/unidades
    * Admins → Todos os chamados
    * Colaboradores → conforme os tipos de chamados atribuidos a ele

### Anexos

* Upload de arquivos via Active Storage
* Imagem ou Video
* Associação com chamados

## 🔐 Controle de Acesso

A autenticação e autorização são gerenciadas com **Devise**, garantindo:

* Login seguro
* Restrição de rotas por perfil
* Controle de permissões baseado em tipo de usuário

---

## 🧠 Regras de Negócio Importantes

* Chamados sempre iniciam com um **status padrão**
* Apenas **administradores e colaboradores** podem alterar status
* A **data de finalização** é registrada automaticamente ao concluir
* Moradores só interagem com:

  * Seus chamados
  * Unidades vinculadas

---

## 🗄️ Modelagem de Dados

### 📌 Principais entidades

* Users
* Blocks
* Units
* Tickets (Chamados)
* TicketTypes
* Statuses
* Comments
* Attachments (Active Storage)

---

## 🧩 Diagrama ERD

> (Adicionar aqui o diagrama ERD do banco)

Sugestão:

* Pode usar ferramentas como:

  * dbdiagram.io
  * draw.io
  * rails-erd

---

## 🔄 Versionamento de Banco

* Utilização de **migrations do Rails**
* Permite:

  * Criação do banco do zero
  * Versionamento de alterações
  * Reprodutibilidade do ambiente

---


## 📌 Possíveis Melhorias Futuras

* Implementação de testes (RSpec)
* Auditoria de ações
* Notificações (email ou push)
* Dashboard com métricas
* Melhorias de UX/UI

---

## 📝 Considerações Finais

O sistema atende aos requisitos propostos no desafio, incluindo:

* Controle de acesso por perfil
* Modelagem relacional consistente
* Gestão completa de chamados
* Estrutura escalável e organizada

A documentação pode ser expandida com:

* Decisões arquiteturais
* Problemas enfrentados
* Melhorias implementadas

---



