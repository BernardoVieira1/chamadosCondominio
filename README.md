# Sistema de Gerenciamento de Chamados para Condomínio

Este projeto foi desenvolvido como solução para o desafio técnico descrito no documento fornecido, com o objetivo de criar um sistema de gerenciamento de chamados para condomínios.

A aplicação permite o gerenciamento de:

* Estrutura do condomínio (blocos, andares e unidades)
* Usuários (administradores, colaboradores e moradores)
* Chamados (criação, acompanhamento e finalização)
* Anexos e comentários em chamados 

### Tecnologias Utilizadas

* **Backend e Frontend:** Ruby on Rails (MVC)
* **Banco de dados:** PostgreSQL
* **Autenticação:** Devise
* **Upload de arquivos:** Active Storage
* **Containerização:** Docker + Docker Compose
* **Deploy:** Render e Neon (PostgreSQL)

## Decisões Técnicas

### Autenticação
Foi utilizado o Devise para autenticação por ser uma solução já consolidada no Rails, oferecendo login seguro, controle de sessão e recursos prontos como current_user e authenticate_user!.

### Modelagem de Usuários
Foi adotada uma única tabela users com um campo role, já que todos os tipos de usuário compartilham os mesmos dados de autenticação. O controle de acesso é feito na aplicação, mantendo a estrutura simples sem perder segurança.

### Status dos Chamados
Os status possuem dois campos, um para indicar o início e outro para indicar a conclusão. Isso permite que o administrador tenha liberdade para configurar os fluxos, mantendo sempre um começo e um fim bem definidos. Também existem validações para evitar conflitos.

### Anexos
Foi utilizado o Active Storage para gerenciar os arquivos dos chamados. Isso permite o upload de arquivos sem precisar alterar a estrutura da tabela principal, mantendo o modelo mais limpo.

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

### Configurar as variáveis de ambiente

```bash
cp .env.example .env
```
Edite o arquivo `.env` com as variáveis necessárias
```
RAILS_ENV=development

POSTGRES_DB=teste_chamados_condominio_development
POSTGRES_PASSWORD=postgres
POSTGRES_USER=postgres
DB_HOST=db
DB_PORT=5432

```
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

### Configurar as variáveis de ambiente

```bash
cp .env.example .env
```
Edite o arquivo `.env` com as variáveis necessárias
```
RAILS_ENV=development

POSTGRES_DB=teste_chamados_condominio_development
POSTGRES_PASSWORD=postgres
POSTGRES_USER=postgres
DB_HOST=db
DB_PORT=5432

```
### Subir a aplicação

```bash
docker compose up
```

# Acesso ao sistema

Após executar o sistema ele estará disponível em:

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

Como pré-requisito foi utilizado o **postgreSQL** e as **migrations do Rails** que são executadas automaticamente durante o setup do container, garantindo a criação do banco do zero.
Foi utlizado o Active storage que cria tabelas no banco para salvar as referências 

## Seeds
O sistema cria automaticamente:
- 1 usuário administrador
- Status padrão: "Aberto"
- Status de conclusão: "Concluído"

### Diagrama ERD
<img width="700"  alt="ERD_DB" src="https://github.com/user-attachments/assets/ee4e212a-4c3b-4906-a394-3bdc242ec150" />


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
* Visualizar unidades vinculadas
* Inclusão de descrição e anexos
* Comentários em chamados próprios


# Estrutura do Condomínio

### Blocos e unidades
O sistema permite o cadastro de blocos com:

* Identificação do bloco
* Quantidade de andares
* Número de apartamentos por andar

A partir dessas informações:

* As **unidades são geradas automaticamente**
* Seguem um padrão identificável (bloco + andar + número)

### Gestão de Usuários

* Cadastro de usuários
* Definição de perfis (admin, colaborador e morador)
* Associação de moradores a unidades
* Associação de colaboradores a tipos de chamado

### Gestão de Chamados

* Criação de chamados por moradores ou administradores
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

    * Moradores → Apenas seus chamados/unidades
    * Admins → Todos os chamados
    * Colaboradores → Conforme os tipos de chamados atribuidos a ele

### Anexos

* Upload de arquivos via Active Storage
* Imagem ou Vídeo
* Associação com chamados

## Controle de Acesso

A autenticação e autorização são gerenciadas com **Devise**, garantindo:

* Login seguro
* Restrição de rotas por perfil
* Controle de permissões baseado em tipo de usuário


## Regras de Negócio

* Chamados sempre iniciam com um **status padrão definido pelo administrador**
* Apenas **administradores e colaboradores** podem alterar status
* A **data de finalização** é registrada automaticamente ao concluir
* Moradores só interagem com:

  * Seus chamados
  * Unidades vinculadas

