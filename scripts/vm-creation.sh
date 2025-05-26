# Set variables
RESOURCE_GROUP="kdg"
LOCATION="westeurope"
VM_NAME="infra3project"
ADMIN_USER="liza"
SSH_KEY_PATH="$HOME/.ssh/id_rsa.pub"
VNET_NAME="demo2005-vnet"
SUBNET_NAME="default"
ZONE="2"
VM_SIZE="Standard_B2s"
IMAGE="almalinux:almalinux:9_5-gen2:latest"

# Create resource group (if not already created)
az group create --name $RESOURCE_GROUP --location $LOCATION

# Create VM
az vm create \
  --resource-group $RESOURCE_GROUP \
  --name $VM_NAME \
  --image $IMAGE \
  --size $VM_SIZE \
  --admin-username $ADMIN_USER \
  --ssh-key-values $SSH_KEY_PATH \
  --custom-data config.txt \
  --public-ip-sku Standard \
  --zone $ZONE \
  --vnet-name $VNET_NAME \
  --subnet $SUBNET_NAME
