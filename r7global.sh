#!/usr//bin/env bash

# The credential information for the event stream 
USER="admin"

# The password need to be set localy only and not push to the repo.
PASS="BmoA7Nxfk9--0-EC"

# The AAP administrator credential
ADMIN_USER="BmoA7Nxfk9--0-EC"

# The password need to be set localy only and not push to the repo.
ADMIN_PASS="BmoA7Nxfk9--0-EC"

# The test time in Minuts
TEST_TIME=2

# Events per seconds
EVPSEC=5

# Jobs per minute
JPM=5

# when testing SaaS - on ly the cluster name is changed between different deployments
Cluster_name="pnq8co"

function set_auth {
    user=$1
    password=$2
    BAUTH=$(echo -n "${user}:${password}" | base64)
    echo ${BAUTH}
}


BAUTH=$(set_auth ${USER} ${PASS})
AUTH="Authorization: Basic ${BAUTH}"

ABAUTH=$(set_auth ${ADMIN_USER} ${ADMIN_PASS})
ADMIN_AUTH="Authorization: Basic ${ABAUTH}"

HEAD="Content-Type: application/json"

Base_URL="https://platform.cus-${Cluster_name}.aws.ansiblecloud.com"
Base_API="eda-event-streams/api/eda/v1/external_event_stream"

# sleep time between events which should fire jobs on the AAP
((JPM_Sleep=60/${JPM}))

# The uuid of event streams URL in the EDA - need to be update for every new ES which created.

declare -A EES_hash=(["rule1"]="6a7d2222-1bd6-49cf-8034-4e2e7c2335e6"
["rule2"]="25d74ade-82e4-4617-8f52-d484a058bc88"
["rule3"]="04450952-d170-4636-8960-82e462637f25"
["rule4"]="d953f99b-00c1-434b-906c-b09dc5979bf6"
["rule5"]="875da3f0-f0e3-4387-bdc1-b354d6b7cb5a"
["rule6"]="2acc723a-33b6-4211-93f4-edd491440fab"
["rule7"]="1d0d395e-4e51-4557-8f16-893864342ff1"
["rule8"]="78971ec4-9447-4b8a-a4a4-6efbf0aba68f"
["rule9"]="5ec0bbb5-37eb-4823-88e5-0e55ad678d9d"
["rule10"]="aa4e6de3-1dd6-4442-88eb-15f423a3b340"
["rule11"]="e2548c7e-02db-45bf-b2e4-dc4afa2cf579"
["rule12"]="03eb6595-e9f0-424a-8bbd-db6d5b0f4e40"
["rule13"]="d45d2b0f-863c-4509-8261-96f80ec5d99d"
["rule14"]="6031581f-bfc3-4983-a68b-1b4170817c28"
["rule15"]="6031581f-bfc3-4983-a68b-1b4170817c28")

# calculate the number of event to send as factor of test runtime + 2 minutes
((EVENTS=${TEST_TIME}*60+120))       
((JOB_EVENTS=${TEST_TIME}*${JPM}))    

function get_url {
    BURL="${Base_URL}/${Base_API}/${1}/post/"
    echo ${BURL}
}

function get_hostname {
    # getting host name
	HN=$((1 + $RANDOM % 500))
	HOST="host-${HN}.example.com"
    echo ${HOST}
}

function test_done {
    echo "The test is done !"
    exit
}
