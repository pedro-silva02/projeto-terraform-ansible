# Projeto de Infraestrutura como Código — Terraform e Ansible

## Sobre o projeto

Este projeto tem como objetivo provisionar e configurar uma infraestrutura composta por três máquinas virtuais Linux, utilizando ferramentas de Infraestrutura como Código (IaC).

O Terraform é responsável pela criação da infraestrutura virtual, enquanto o Ansible realiza a configuração dos servidores, instalação dos serviços e implantação da aplicação.

## Tecnologias utilizadas

- Ubuntu Linux
- Terraform
- Ansible
- KVM / Libvirt
- Python
- Flask
- PostgreSQL
- Nginx
- Git e GitHub

## Arquitetura da infraestrutura

A infraestrutura é composta por três máquinas virtuais:

| Máquina | Função | Serviço |
|---|---|---|
| vm-app | Servidor da aplicação | API Flask |
| vm-proxy | Servidor de proxy reverso | Nginx |
| vm-db | Servidor de banco de dados | PostgreSQL |

As máquinas estão conectadas por uma rede virtual privada com NAT, gerenciada pelo Libvirt.

### Fluxo da aplicação

1. O cliente realiza uma requisição HTTP.
2. O Nginx recebe a requisição na máquina vm-proxy.
3. O Nginx encaminha a requisição para a API Flask na vm-app.
4. A aplicação consulta os dados armazenados no PostgreSQL na vm-db.
5. O resultado retorna ao cliente por meio do proxy reverso.

## Estrutura do projeto

```text
projeto-terraform-ansible/
│
├── ansible/
│   ├── ansible.cfg
│   ├── inventory/
│   │   └── hosts.ini
│   └── playbooks/
│       └── site.yml
│
├── terraform/
│   ├── cloud-init/
│   │   ├── meta-data
│   │   └── user-data
│   ├── cloudinit.tf
│   ├── machines.tf
│   ├── main.tf
│   └── network.tf
│
└── README.md
```

## Provisionamento com Terraform

O Terraform é utilizado para criar a rede virtual e as três máquinas virtuais.

Entre suas responsabilidades estão:

- Configuração do provedor Libvirt.
- Criação da rede privada com NAT.
- Configuração do DHCP.
- Provisionamento das máquinas virtuais.
- Configuração inicial utilizando Cloud-init.

Para iniciar o provisionamento, entre na pasta:

```bash
cd terraform
```

Inicialize o Terraform:

```bash
terraform init
```

Verifique a configuração:

```bash
terraform validate
```

Visualize o planejamento:

```bash
terraform plan
```

Aplique a infraestrutura:

```bash
terraform apply
```

## Configuração com Ansible

Após o provisionamento das máquinas, o Ansible é utilizado para configurar os servidores automaticamente.

O playbook `site.yml` realiza:

- Instalação e configuração do PostgreSQL.
- Criação do banco de dados e da tabela de produtos.
- Instalação das dependências da aplicação Python.
- Implantação da API Flask.
- Configuração do serviço da aplicação com systemd.
- Instalação e configuração do Nginx.
- Configuração do proxy reverso.

Para executar, entre na pasta:

```bash
cd ansible
```

Configure a variável de ambiente `APP_DB_PASSWORD` com a senha utilizada pelo banco de dados.

Execute o playbook:

```bash
ansible-playbook -i inventory/hosts.ini playbooks/site.yml
```

## Testes realizados

Foram realizados testes para verificar o funcionamento da infraestrutura e da aplicação.

### Teste da API

A API pode ser acessada diretamente pelo servidor da aplicação:

```bash
curl http://10.10.20.125:8080/products
```

### Teste do proxy reverso

A aplicação também pode ser acessada pelo Nginx:

```bash
curl http://10.10.20.102/products
```

### Persistência dos dados

Foi realizado um teste de reinicialização da máquina responsável pelo banco de dados. Após a reinicialização, os produtos continuaram disponíveis na API.

### Teste de idempotência

O playbook Ansible foi executado novamente para verificar se a configuração já aplicada permanecia estável.

Resultado obtido:

| Máquina | Changed | Failed |
|---|---:|---:|
| vm-app | 0 | 0 |
| vm-db | 0 | 0 |
| vm-proxy | 0 | 0 |

O resultado demonstra a idempotência da configuração: após a primeira execução, uma nova execução do playbook não realizou alterações nos servidores.

## Considerações finais

O projeto demonstra a utilização conjunta do Terraform e do Ansible para automatizar o provisionamento e a configuração de uma infraestrutura virtual.

Com essa abordagem, foi possível criar três servidores Linux, configurar os serviços necessários, disponibilizar uma API com banco de dados e implementar um proxy reverso, reduzindo a necessidade de configurações manuais.
