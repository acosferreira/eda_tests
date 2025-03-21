#!/usr//bin/env bash

# The credential information for the event stream 
USER="admin"

# The password need to be set localy only and not push to the repo.
PASS="LtFyQ__jl2f-IR08"

# The AAP administrator credential
ADMIN_USER="LtFyQ__jl2f-IR08"

# The password need to be set localy only and not push to the repo.
ADMIN_PASS="LtFyQ__jl2f-IR08"

# The test time in Minuts
TEST_TIME=2

# Events per seconds
EVPSEC=20

# Jobs per minute
JPM=20

# when testing SaaS - on ly the cluster name is changed between different deployments
Cluster_name="fd4y0d"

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

# Event streams 1/2/3
#EES_array=("42dbece1-5fb6-4830-b2c8-0ddb5d63ddce" "2865a9c1-2d4b-47da-aaef-138052063c9e" "872bfb8d-6470-4b19-978e-41e0aa7ca315")

# Event streams 4/5/6
#
#EES_array=("e429765c-7711-4f58-b647-15c5045b831c" "0498b126-1321-450e-a54e-9938f5ef1995")
#EES_array=("d44ae2f3-b090-4e32-b44a-d3d88b76459e" "0498b126-1321-450e-a54e-9938f5ef1995" "e429765c-7711-4f58-b647-15c5045b831c")
EES_array=("0498b126-1321-450e-a54e-9938f5ef1995" "e429765c-7711-4f58-b647-15c5045b831c" "dfdaa1c2-539b-4da9-9230-5ce5a8fc6e57" "22851c74-19cd-41f9-8603-01ede8899dd3" "c32f3d5b-1912-478b-8978-8ca9869e00cb" "8af2d91e-39ab-4712-8000-ec8ab59f71c9" "d44ae2f3-b090-4e32-b44a-d3d88b76459e" "7f2c7e9a-f179-4fb8-bbbb-5ec3ef7a53a6" "2daa2f5f-b422-441c-9882-7394599632ea" "3613d0d0-56fc-4f9d-a24f-14f01c18ca7f" "2538f9d2-76db-4385-83ac-80f447c9df7c" "d11a82cc-617a-4702-b419-348168e6f29b" "d6c3af1c-3e86-4c5d-8c35-1251628cd5a8" "b196a745-72db-451c-998c-1f7698d8d128" "4c5cfee9-74b9-4e8e-8d93-f70449d61284")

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
