#!/bin/bash

# Configurações
CONTROLLER_URL="https://platform.cus-fd4y0d.aws.ansiblecloud.com"
# API_TOKEN="hKhmN3DLWnmJuIiz1ycTOS12ERPfqK"
API_TOKEN="DHhHhThmAOdRA8cTtliCHSz5cofyEn"
INVENTORY_ID=401   
NUM_HOSTS=500    # Número total de hosts a criar
BATCH_SIZE=100    
# Cabeçalhos para autenticação

AUTH="Authorization: Bearer $API_TOKEN"
HEAD="Content-Type: application/json"

# URL da API de Hosts
#HOSTS_URL="https://platform.cus-fd4y0d.aws.ansiblecloud.com/api/controller/v2/hosts/"
HOSTS_URL="https://platform.cus-2gvvt3.aws.ansiblecloud.com/api/controller/v2/hosts/"

# Função para criar hosts em lotes
create_hosts() {
    local start=$1
    local end=$2
    
    for i in $(seq $start $end); do
        NAME="host-""${i}"".example.com"
        VAR=$'ansible_python_interpreter: \'{{ ansible_playbook_python }}\'\nansible_connection: local'
        DATA=$(jq -n --arg name "$NAME" \
             --arg inventory "1" \
             --arg variables "$VAR" \
             '{name: $name, inventory: ($inventory | tonumber), variables: $variables}')
        echo $DATA
        response=$(curl -sk -X POST ${HOSTS_URL} -H "${AUTH}" -H "${HEAD}" -d "${DATA}" )
    done
}

for ((i=400; i<=NUM_HOSTS; i+=BATCH_SIZE)); do
    end=$((i + BATCH_SIZE - 1))
    if [[ $end -gt $NUM_HOSTS ]]; then
        end=$NUM_HOSTS
    fi
    create_hosts $i $end
    
done

echo "🎉 Processo concluído!"