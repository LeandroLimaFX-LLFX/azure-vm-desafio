# Desafio: Criando Máquinas Virtuais no Azure

Este repositório contém a documentação e scripts de apoio para o desafio prático sobre criação de máquinas virtuais (VMs) no Microsoft Azure.

Conteúdo

- scripts/create-vm.ps1 - Script PowerShell que utiliza o Azure CLI (z) para criar uma VM (suporta Windows e Linux básicos).
- .gitignore - Padrões úteis para evitar commitar arquivos sensíveis/temporários.
- images/ - Pasta para você adicionar capturas de tela (opcional).

Objetivos

- Consolidar conceitos de criação e configuração de VMs no Azure.
- Documentar o processo técnico de forma clara.
- Publicar o trabalho em um repositório público no GitHub.

Pré-requisitos

- Conta ativa no Azure com permissão para criar recursos.
- Azure CLI instalado (https://learn.microsoft.com/cli/azure/install-azure-cli).
- PowerShell (Windows) — o script foi pensado para ser executado no PowerShell do Windows.
- (Opcional) Chave SSH para VMs Linux.

Como usar

1. Faça login no Azure:

   az login

2. Opcional: selecione a subscription correta:

   az account set --subscription "<Nome-ou-ID-da-subscription>"

3. Execute o script para criar uma VM (exemplo Windows):

   .\\scripts\\create-vm.ps1 -resourceGroup "rg-vm-demo" -vmName "vm-demo-windows" -location "eastus" -image "Win2019Datacenter"

4. Para criar uma VM Linux com SSH (usa sua chave pública no ~/.ssh/id_rsa.pub por padrão):

   .\\scripts\\create-vm.ps1 -resourceGroup "rg-vm-demo" -vmName "vm-demo-linux" -location "eastus" -image "UbuntuLTS" -useSSHKey

Saída esperada

- Grupo de recursos criado (se não existir).
- VM criada com IP público (quando aplicável).
- O script imprime o IP público ao final.

Segurança

- Nunca comite senhas ou chaves privadas no repositório.
- Use secret stores (Key Vault) ou variáveis seguras em pipelines para automação.

Próximos passos (opcionais)

- Adicionar template ARM / Bicep ou módulos Terraform para infra como código.
- Incluir capturas de tela na pasta /images.

Licença

Coloque aqui a licença do seu trabalho, se desejar.
