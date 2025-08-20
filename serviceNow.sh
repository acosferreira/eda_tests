#!/usr//bin/env bash

source ./global.sh

# ev_stream=$1
ev_stream=("6f539638-0a84-419f-a8ec-638f97a7d156")
ev_per_sec=$2

if [[ ${ev_stream} == "" ]] ; then
	ev_stream=0
fi


if [[ ${ev_per_sec} == "" ]] ; then
	ev_per_sec=15
fi


((total_es=${#ev_stream[@]}-1))
for time in $(seq 0 3) ; do
	for index in $(seq 0 $total_es) ; do
		echo $index
		BURL="$(get_url ${ev_stream[$index]})"
		echo $BURL
		# for rule  in $(seq 0 $total_es) ; do
			NUM=$((rule+1))
			DATA="{'name':'ServiceNow','i': $BURL, 'meta': {'hosts': '$(get_hostname)'}}"
			echo $DATA
			
			for j in `seq 1 ${ev_per_sec}` ; do
				curl -X POST -H "${HEAD}" -H "${AUTH}" ${BURL} --data-raw "${DATA}"  &
			done
			#   sleep 1
		# done
		sleep 1
	done
	#  sleep 1
done

test_done
