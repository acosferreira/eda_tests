#!/bin/bash

# Configurações
CONTROLLER_URL="https://platform.cus-fd4y0d.aws.ansiblecloud.com"
API_TOKEN="hKhmN3DLWnmJuIiz1ycTOS12ERPfqK"
INVENTORY_ID=1   
NUM_EVENTS=15    # Número total de Events a criar
BATCH_SIZE=15    
# Cabeçalhos para autenticação

AUTH="Authorization: Bearer $API_TOKEN"
HEAD="Content-Type: application/json"

# URL da API de Hosts
ACTIVATION_URL="https://platform.cus-fd4y0d.aws.ansiblecloud.com/api/eda/v1/activations/"

# Função para criar hosts em lotes
create_activations() {
    local start=$1
    local end=$2
    
    for i in $(seq $start $end); do
        NAME="Rule ""${i}"
        {
            "organization_id": 1,
            "restart_policy": "on-failure",
            "log_level": "error",
            "is_enabled": true,
            "name": "Rule 1",
            "project_id": 2,
            "rulebook_id": 56,
            "eda_credentials": [
                2
            ],
            "decision_environment_id": 1,
            "source_mappings": "- source_name: __SOURCE_1\n  event_stream_id: 2\n  event_stream_name: Event 1\n  rulebook_hash: 5dfb6ef6e097ba0b3e6accd556e634f8dcc72236b8781cf21199b15c47914595\n"
        }
        
        DATA=$(jq -n --arg name "$NAME" \
             --arg organization_id "1" \
             --arg restart_policy "on-failure" \
             --arg log_level "error" \
             --arg is_enabled "true" \
             --arg project_id "7" \
             --arg eda_credential_id "[2]" \
             --arg decision_environment_id "1" \
             --arg source_mappings "1" \
             '{name: $name, organization_id: ($organization_id | tonumber), test_mode: $test_mode, enabled: $enabled, type_id: ($type_id | tonumber), eda_credential_id: $eda_credential_id, event_stream_type: $event_stream_type}')
        echo $DATA
        response=$(curl -sk -X POST ${ACTIVATION_URL} -H "${AUTH}" -H "${HEAD}" -d "${DATA}" )
    done
}

for ((i=2; i<=NUM_EVENTS; i+=BATCH_SIZE)); do
    end=$((i + BATCH_SIZE - 1))
    if [[ $end -gt $NUM_HOSTS ]]; then
        end=$NUM_EVENTS
    fi
    create_events $i $end
    
done

echo "🎉 Processo concluído!"