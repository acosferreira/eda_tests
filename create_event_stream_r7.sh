#!/bin/bash
USER="admin"

# The password need to be set localy only and not push to the repo.
PASS="BmoA7Nxfk9--0-EC"

# The AAP administrator credential
ADMIN_USER="BmoA7Nxfk9--0-EC"

# The password need to be set localy only and not push to the repo.
ADMIN_PASS="BmoA7Nxfk9--0-EC"

# Configurações
CONTROLLER_URL="https://platform.cus-pnq8co.aws.ansiblecloud.com"
# API_TOKEN="hKhmN3DLWnmJuIiz1ycTOS12ERPfqK"
API_TOKEN="AjYglyqHBwtdrhP9Hg8H9mbdCSqEP7"
INVENTORY_ID=1   
NUM_EVENTS=15    # Número total de Events a criar
BATCH_SIZE=15    
# Cabeçalhos para autenticação

AUTH="Authorization: Bearer $API_TOKEN"
HEAD="Content-Type: application/json"

# URL da API de Hosts
# EVENT_URL="https://platform.cus-fd4y0d.aws.ansiblecloud.com/api/eda/v1/event-streams/"
EVENT_URL="https://platform.cus-pnq8co.aws.ansiblecloud.com/api/eda/v1/event-streams/"

# Função para criar hosts em lotes
create_events() {
    local start=$1
    local end=$2
    
    for i in $(seq 1 15); do
        NAME="Event ""${i}"
        
        DATA=$(jq -n --arg name "$NAME" \
             --arg organization_id "1" \
             --arg test_mode "false" \
             --arg enabled "true" \
             --arg type_id "7" \
             --arg eda_credential_id "4" \
             --arg event_stream_type "basic" \
             '{name: $name, organization_id: ($organization_id | tonumber), test_mode: $test_mode, enabled: $enabled, type_id: ($type_id | tonumber), eda_credential_id: $eda_credential_id, event_stream_type: $event_stream_type}')
        echo $DATA
        response=$(curl -sk -X POST ${EVENT_URL} -H "${AUTH}" -H "${HEAD}" -d "${DATA}" )
        echo $response
    done
}

for ((i=1; i<=NUM_EVENTS; i+=BATCH_SIZE)); do
    end=$((i + BATCH_SIZE - 1))
    if [[ $end -gt $NUM_HOSTS ]]; then
        end=$NUM_EVENTS
    fi
    create_events $i $end
    
done

echo "🎉 Processo concluído!"