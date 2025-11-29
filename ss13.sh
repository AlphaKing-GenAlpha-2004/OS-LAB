#!/bin/bash
fcfs()
{
  read -p "Enter Arrival Time (space-separated): " -a AT
  read -p "Enter Burst Time (space-separated): " -a BT
  n=${#AT[@]}
  CT=()
  TAT=()
  WT=()
  CT[0]=$(( AT[0] + BT[0] ))
  for (( i=1; i<n; i++ )); do
    if (( CT[i-1] < AT[i] )); then
      CT[i]=$(( AT[i] + BT[i] ))
    else
      CT[i]=$(( CT[i-1] + BT[i] ))
    fi
  done
  for (( i=0; i<n; i++ )); do
    TAT[i]=$(( CT[i] - AT[i] ))
    WT[i]=$(( TAT[i] - BT[i] ))
  done
  echo "Completion Time: ${CT[@]}"
  echo "Turnaround Time: ${TAT[@]}"
  echo "Waiting Time: ${WT[@]}"
}
sjf()
{
  read -p "Enter Arrival Time (space-separated): " -a AT
  read -p "Enter Burst Time (space-separated): " -a BT
  n=${#AT[@]}
  CT=()
  TAT=()
  WT=()
  PROC=($(seq 0 $((n-1))))
  for (( i=0; i<n; i++ )); do
    for (( j=i+1; j<n; j++ )); do
      if (( AT[j] < AT[i] )) || (( AT[j] == AT[i] && BT[j] < BT[i] )); then
        temp=${AT[i]} AT[i]=${AT[j]} AT[j]=$temp
        temp=${BT[i]} BT[i]=${BT[j]} BT[j]=$temp
        temp=${PROC[i]} PROC[i]=${PROC[j]} PROC[j]=$temp
      fi
    done
  done
  time=0
  for (( i=0; i<n; i++ )); do
    if (( time < AT[i] )); then
      time=${AT[i]}
    fi
    time=$((time + BT[i]))
    CT[PROC[i]]=$time
  done
  for (( i=0; i<n; i++ )); do
    TAT[i]=$(( CT[i] - AT[i] ))
    WT[i]=$(( TAT[i] - BT[i] ))
  done

  echo "Completion Time: ${CT[@]}"
  echo "Turnaround Time: ${TAT[@]}"
  echo "Waiting Time: ${WT[@]}"
}
srtf()
{
  read -p "Enter Arrival Time (space-separated): " -a AT
  read -p "Enter Burst Time (space-separated): " -a BT
  n=${#AT[@]}
  REM_BT=("${BT[@]}")
  CT=()
  TAT=()
  WT=()
  time=0
  completed=0
  smallest=-1

  while (( completed < n )); do
    smallest=-1
    for (( i=0; i<n; i++ )); do
      if (( AT[i] <= time && REM_BT[i] > 0 )); then
        if (( smallest == -1 || REM_BT[i] < REM_BT[smallest] )); then
          smallest=$i
        fi
      fi
    done

    if (( smallest == -1 )); then
      time=$((time + 1))
    else
      REM_BT[smallest]=$(( REM_BT[smallest] - 1 ))
      time=$((time + 1))
      if (( REM_BT[smallest] == 0 )); then
        CT[smallest]=$time
        completed=$((completed + 1))
      fi
    fi
  done
  for (( i=0; i<n; i++ )); do
    TAT[i]=$(( CT[i] - AT[i] ))
    WT[i]=$(( TAT[i] - BT[i] ))
  done

  echo "Completion Time: ${CT[@]}"
  echo "Turnaround Time: ${TAT[@]}"
  echo "Waiting Time: ${WT[@]}"
}
round_robin()
{
  read -p "Enter Arrival Time (space-separated): " -a AT
  read -p "Enter Burst Time (space-separated): " -a BT
  read -p "Enter Time Quantum: " tq
  n=${#AT[@]}
  REM_BT=("${BT[@]}")
  CT=()
  TAT=()
  WT=()
  time=0
  queue=()
  completed=0

  while (( completed < n )); do
    for (( i=0; i<n; i++ )); do
      if (( REM_BT[i] > 0 && AT[i] <= time )); then
        if (( REM_BT[i] > tq )); then
          REM_BT[i]=$(( REM_BT[i] - tq ))
          time=$((time + tq))
        else
          time=$((time + REM_BT[i]))
          REM_BT[i]=0
          CT[i]=$time
          completed=$((completed + 1))
        fi
      fi
    done
  done
  for (( i=0; i<n; i++ )); do
    TAT[i]=$(( CT[i] - AT[i] ))
    WT[i]=$(( TAT[i] - BT[i] ))
  done

  echo "Completion Time: ${CT[@]}"
  echo "Turnaround Time: ${TAT[@]}"
  echo "Waiting Time: ${WT[@]}"
}
hrrn()
{
  read -p "Enter Arrival Time (space-separated): " -a AT
  read -p "Enter Burst Time (space-separated): " -a BT
  n=${#AT[@]}
  CT=()
  TAT=()
  WT=()
  completed=0
  time=0
  is_completed=($(for i in {1..n}; do echo 0; done))

  while (( completed < n )); do
    max_ratio=-1
    selected=-1
    for (( i=0; i<n; i++ )); do
      if (( is_completed[i] == 0 && AT[i] <= time )); then
        wt=$((time - AT[i]))
        ratio=$((BT[i] + wt / BT[i]))
        if (( ratio > max_ratio )); then
          max_ratio=$ratio
          selected=$i
        fi
      fi
    done

    if (( selected == -1 )); then
      time=$((time + 1))
    else
      time=$((time + BT[selected]))
      CT[selected]=$time
      is_completed[selected]=1
      completed=$((completed + 1))
    fi
  done
  for (( i=0; i<n; i++ )); do
    TAT[i]=$(( CT[i] - AT[i] ))
    WT[i]=$(( TAT[i] - BT[i] ))
  done

  echo "Completion Time: ${CT[@]}"
  echo "Turnaround Time: ${TAT[@]}"
  echo "Waiting Time: ${WT[@]}"
}
while true; do
  echo "Choose a Scheduling Algorithm:"
  echo "1. First-Come, First-Served (FCFS)"
  echo "2. Shortest Job First (SJF)"
  echo "3. Shortest Remaining Time First (SRTF)"
  echo "4. Round Robin (RR)"
  echo "5. Highest Response Ratio Next (HRRN)"
  echo "6. Exit"
  read -p "Enter your choice: " choice

  case $choice in
    1) fcfs ;;
    2) sjf ;;
    3) srtf ;;
    4) round_robin ;;
    5) hrrn ;;
    6) echo "Exiting..." ; exit ;;
    *) echo "Invalid choice. Please try again." ;;
  esac
done
