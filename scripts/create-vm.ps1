<#
.SYNOPSIS
    Script para criar uma VM no Azure via Azure CLI.

.DESCRIPTION
    Este script usa comandos z para criar um resource group, uma virtual network,
    um public IP, uma network interface, e uma VM simples. Suporta imagem Windows ou Linux.

.PARAMETER resourceGroup
    Nome do resource group.

.PARAMETER vmName
    Nome da VM.

.PARAMETER location
    Região Azure (ex: eastus).

.PARAMETER image
    Imagem a ser usada (ex: Win2019Datacenter, UbuntuLTS).

.PARAMETER useSSHKey
    Se presente, configura a VM Linux para usar a chave pública (~/.ssh/id_rsa.pub).

.EXAMPLE
    .\\create-vm.ps1 -resourceGroup rg-vm-demo -vmName vm-demo -location eastus -image UbuntuLTS -useSSHKey
#>

param(
    [Parameter(Mandatory=True)] [string] ,
    [Parameter(Mandatory=True)] [string] ,
    [Parameter(Mandatory=True)] [string] ,
    [Parameter(Mandatory=True)] [string] ,
    [switch] 
)

function Ensure-AzCli {
     = Get-Command az -ErrorAction SilentlyContinue
    if (-not ) {
        Write-Error "Azure CLI não encontrado. Instale a partir de https://aka.ms/install-azure-cli"
        exit 1
    }
}

Ensure-AzCli

Write-Host "Verificando existência do resource group ''..."
 = az group show --name  --query name -o tsv 2>
if (-not ) {
    Write-Host "Criando resource group  em "
    az group create --name  --location  | Out-Null
} else {
    Write-Host "Resource group já existe."
}

 = "vnet-"
 = "subnet-"
 = "pip-"
 = "nic-"

Write-Host "Criando vnet e subnet..."
az network vnet create --resource-group  --name  --subnet-name  --location  | Out-Null

Write-Host "Criando Public IP..."
az network public-ip create --resource-group  --name  --allocation-method Static --sku Standard | Out-Null

Write-Host "Criando Network Interface..."
az network nic create --resource-group  --name  --vnet-name  --subnet  --public-ip-address  | Out-Null

Write-Host "Criando VM ..."

if () {
     = Join-Path C:\Users\Leandro ".ssh\id_rsa.pub"
    if (-not (Test-Path )) {
        Write-Error "Chave pública SSH não encontrada em . Gere com: ssh-keygen -t rsa -b 4096"
        exit 1
    }
     = Get-Content  -Raw
    az vm create --resource-group  --name  --nics  --image  --admin-username azureuser --ssh-key-value "" --location  --no-wait | Out-Null
} else {
    # Se for Windows, gera senha temporária
    if ( -match "Win") {
         = [System.Web.Security.Membership]::GeneratePassword(16,3)
        az vm create --resource-group  --name  --nics  --image  --admin-username azureuser --admin-password  --location  --no-wait | Out-Null
        Write-Host "Senha temporária para a VM: "
    } else {
        # Linux sem chave - cria usuário com senha aleatória
         = [System.Web.Security.Membership]::GeneratePassword(16,3)
        az vm create --resource-group  --name  --nics  --image  --admin-username azureuser --admin-password  --location  --no-wait | Out-Null
        Write-Host "Senha temporária para a VM (Linux): "
    }
}

Write-Host "Aguardando provisionamento... (pode demorar alguns minutos)"
Start-Sleep -Seconds 5

# Recupera IP público
 = az network public-ip show --resource-group  --name  --query ipAddress -o tsv
Write-Host "IP público da VM: "

Write-Host "Concluído."
