#!/usr//bin/env bash

source ./global.sh

# ev_stream=$1
ev_stream=EES_array
ev_per_sec=$2

if [[ ${ev_stream} == "" ]] ; then
	ev_stream=0
fi


if [[ ${ev_per_sec} == "" ]] ; then
	ev_per_sec=10
fi


((total_es=${#EES_array[@]}-1))
for time in $(seq 0 10) ; do
	for index in $(seq 0 $total_es) ; do
		echo $index
		BURL="$(get_url ${EES_array[$index]})"
		echo $BURL
		for rule  in $(seq 0 $total_es) ; do
			NUM=$((rule+1))
			RULE_NAME="rule"
			RULE_NAME+="${NUM}"
			DATA="{'name':'$RULE_NAME','i': $rule, 'meta': {'hosts': '$(get_hostname)'}}"
			echo $DATA
			
			for j in `seq 1 ${ev_per_sec}` ; do
				curl -X POST -H "${HEAD}" -H "${AUTH}" ${BURL} --data-raw "${DATA}"  &
			done
			 sleep 0.5
		done
	done
	 sleep 1
done

test_done
