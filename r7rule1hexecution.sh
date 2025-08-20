#!/usr//bin/env bash
source ./r7global.sh 

TEST_TIME=3
JPM=20
ev_per_sec=15


((JOB_EVENTS=${TEST_TIME}*${JPM})) 
((total_es=${#EES_array[@]}-1))
((JPM_Sleep=60/${JPM}))

echo $JOB_EVENTS
echo $JPM_Sleep

Base_URL="https://platform.cus-pnq8co.aws.ansiblecloud.com"
Base_API="eda-event-streams/api/eda/v1/external_event_stream"

echo "BEGINING $(date)"
for i in `seq 1 ${JOB_EVENTS}` ; do

	 for X in `seq 1 15` ; do
		RULE_NAME="rule${X}"
		BURL="${Base_URL}/${Base_API}/${EES_hash[$RULE_NAME]}/post/"
		# echo "${RULE_NAME}"  "${EES_hash[$RULE_NAME]}"
		DATA="{'name':'$RULE_NAME','i': $BURL, 'meta': {'hosts': '$(get_hostname)'}}"
		echo "sending job ${i} . ${X}  - $DATA"
		 curl -X POST -H "${HEAD}" -H "${AUTH}" ${BURL} --data-raw "${DATA}"  &
		# sleep 1
	 done
	 sleep ${JPM_Sleep}
done

echo "ENDING $(date)"
test_done
