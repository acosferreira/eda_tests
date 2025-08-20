#!/usr//bin/env bash

source ./global.sh

# ev_stream=$1
# ev_stream=("d8d74bfb-ec92-4fd4-aecb-da363614e6f0") #RULE2
# ev_stream=("f9cee595-6699-479f-8088-011b1a2b0ff8") #RULE3
# ev_per_sec=$2

TEST_TIME=2
JPM=20
# if [[ ${ev_stream} == "" ]] ; then
# 	ev_stream=0
# fi


# if [[ ${ev_per_sec} == "" ]] ; then
	ev_per_sec=15
# fi

((JOB_EVENTS=1))   
((total_es=${#EES_array[@]}-1))
((JPM_Sleep=60/${JPM}))


echo "BEGINING $(date)"
for i in `seq 1 6` ; do

	for X in `seq 1 15` ; do
		# BURL="$(get_url ${EES_array[$X-1]})"
		
		RULE_NAME="rule${X}"
		BURL="$(get_url ${EES_hash[$RULE_NAME]})"
		echo "${RULE_NAME}"  "${EES_hash[$RULE_NAME]}"
		DATA="{'name':'$RULE_NAME','i': $BURL, 'meta': {'hosts': '$(get_hostname)'}}"
		echo "sending job ${i}.${X}  - $DATA"
		curl -X POST -H "${HEAD}" -H "${AUTH}" ${BURL} --data-raw "${DATA}"  &
		sleep ${JPM_Sleep}
	done
	# done
	SN_URL='https://platform.cus-2gvvt3.aws.ansiblecloud.com/eda-event-streams/api/eda/v1/external_event_stream/6f539638-0a84-419f-a8ec-638f97a7d156/post/'
	SN_DATA="{'name':'ServiceNow','i': $SN_URL, 'meta': {'hosts': '$(get_hostname)'}}"
	echo "sending SN job ${i}  - $SN_DATA"
	curl -X POST -H "${HEAD}" -H "${AUTH}" ${SN_URL} --data-raw "${SN_DATA}"  &
	sleep ${JPM_Sleep}

	EXTRA_URL='https://platform.cus-2gvvt3.aws.ansiblecloud.com/eda-event-streams/api/eda/v1/external_event_stream/04ffbaa7-afe6-4d3b-8b88-c8040740b6c2/post/'
	EXTRA_DATA="{'name':'ruleExtra4','i': $EXTRA_URL, 'meta': {'hosts': '$(get_hostname)'}}"
	echo "sending 4Jobs job ${i}  - $EXTRA_DATA"
	curl -X POST -H "${HEAD}" -H "${AUTH}" ${EXTRA_URL} --data-raw "${EXTRA_DATA}"  &
	sleep ${JPM_Sleep}
	sleep 1h
done
echo "ENDING $(date)"
test_done
