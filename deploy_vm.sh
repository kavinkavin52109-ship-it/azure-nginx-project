az group create --name MyRG --location eastus


az vm create \
  --resource-group MyRG \
  --name MyWebVM \
  --image Ubuntu2204 \
  --size Standard_B1s \
  --admin-username azureuser \
  --generate-ssh-keys \
  --public-ip-sku Standard


az vm open-port --port 80 --resource-group MyRG --name MyWebVM

