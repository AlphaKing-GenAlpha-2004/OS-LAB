#!/bin/hash
declare -a AT    
declare -a BT    
declare -a CT    
declare -a TAT   
declare -a WT    
declare -a P     
echo "Enter the number of processes:"
read n
echo "Enter Arrival Times (space-separated):"
read -a AT
echo "Enter Burst Times (space-separated):"
read -a BT
for ((i=0; i<n; i++)); do
  P[$i]=$i
done
function fcfs
{
  local time=0
  for ((i=0; i<n; i++)); do
    if [ $time -lt ${AT[$i]} ]; then
      time=${AT[$i]}
    fi
    time=$((time + ${BT[$i]}))
    CT[$i]=$time
    TAT[$i]=$((CT[$i] - AT[$i]))
    WT[$i]=$((TAT[$i] - BT[$i]))
  done
}
function sjf
{
  local time=0
  local completed=0
  local visited=()
  for ((i=0; i<n; i++)); do visited[$i]=0; done
  while [ $completed -lt $n ]; do
    local min_bt=9999
    local idx=-1
    for ((i=0; i<n; i++)); do
      if [ ${visited[$i]} -eq 0 ] && [ ${AT[$i]} -le $time ] && [ ${BT[$i]} -lt $min_bt ]; then
        min_bt=${BT[$i]}
        idx=$i
      fi
    done
    if [ $idx -eq -1 ]; then
      time=$((time + 1))
    else
      time=$((time + ${BT[$idx]}))
      CT[$idx]=$time
      TAT[$idx]=$((CT[$idx] - AT[$idx]))
      WT[$idx]=$((TAT[$idx] - BT[$idx]))
      visited[$idx]=1
      completed=$((completed + 1))
    fi
  done
}
function srtf
{
  local time=0
  local completed=0
  local remaining=("${BT[@]}")
  local visited=()
  for ((i=0; i<n; i++)); do visited[$i]=0; done
  while [ $completed -lt $n ]; do
    local min_bt=9999
    local idx=-1
    for ((i=0; i<n; i++)); do
      if [ ${visited[$i]} -eq 0 ] && [ ${AT[$i]} -le $time ] && [ ${remaining[$i]} -lt $min_bt ] && [ ${remaining[$i]} -gt 0 ]; then
        min_bt=${remaining[$i]}
        idx=$i
      fi
    done
    if [ $idx -eq -1 ]; then
      time=$((time + 1))
    else
      remaining[$idx]=$((remaining[$idx] - 1))
      time=$((time + 1))
      if [ ${remaining[$idx]} -eq 0 ]; then
        CT[$idx]=$time
        TAT[$idx]=$((CT[$idx] - AT[$idx]))
        WT[$idx]=$((TAT[$idx] - BT[$idx]))
        visited[$idx]=1
        completed=$((completed + 1))
      fi
    fi
  done
}
function rr
{
  local tq
  echo "Enter Time Quantum:"
  read tq
  local time=0
  local remaining=("${BT[@]}")
  local completed=0
  while [ $completed -lt $n ]; do
    for ((i=0; i<n; i++)); do
      if [ ${remaining[$i]} -gt 0 ] && [ ${AT[$i]} -le $time ]; then
        if [ ${remaining[$i]} -le $tq ]; then
          time=$((time + ${remaining[$i]}))
          remaining[$i]=0
          CT[$i]=$time
          TAT[$i]=$((CT[$i] - AT[$i]))
          WT[$i]=$((TAT[$i] - BT[$i]))
          completed=$((completed + 1))
        else
          time=$((time + tq))
          remaining[$i]=$((remaining[$i] - tq))
        fi
      fi
    done
  done
}
function hrrn
{
  local time=0
  local completed=0
  local visited=()
  for ((i=0; i<n; i++)); do visited[$i]=0; done
  while [ $completed -lt $n ]; do
    local max_ratio=-1
    local idx=-1
    for ((i=0; i<n; i++)); do
      if [ ${visited[$i]} -eq 0 ] && [ ${AT[$i]} -le $time ]; then
        local response_ratio=$(( (time - AT[$i] + BT[$i]) * 100 / BT[$i] ))
        if [ $response_ratio -gt $max_ratio ]; then
          max_ratio=$response_ratio
          idx=$i
        fi
      fi
    done
    if [ $idx -eq -1 ]; then
      time=$((time + 1))
    else
      time=$((time + ${BT[$idx]}))
      CT[$idx]=$time
      TAT[$idx]=$((CT[$idx] - AT[$idx]))
      WT[$idx]=$((TAT[$idx] - BT[$idx]))
      visited[$idx]=1
      completed=$((completed + 1))
    fi
  done
}
