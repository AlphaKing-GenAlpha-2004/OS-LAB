#!/bin/bash
fcfs() {
echo "Enter number of processes:"
read n
declare -a AT BT CT TAT WT
echo "Enter Arrival Time (AT) and Burst Time (BT) for each process:"
for ((i=0; i<n; i++)); do
read AT[i] BT[i]
done
for ((i=0; i<n-1; i++)); do
for ((j=i+1; j<n; j++)); do
if [ "${AT[i]}" -gt "${AT[j]}" ]; then
temp=${AT[i]}
AT[i]=${AT[j]}
AT[j]=$temp
temp=${BT[i]}
BT[i]=${BT[j]}
BT[j]=$temp
fi
done
done
CT[0]=$((AT[0] + BT[0]))
for ((i=1; i<n; i++)); do
if [ "${CT[i-1]}" -lt "${AT[i]}" ]; then
CT[i]=$((AT[i] + BT[i]))
else
CT[i]=$((CT[i-1] + BT[i]))
fi
done
for ((i=0; i<n; i++)); do
TAT[i]=$((CT[i] - AT[i]))
WT[i]=$((TAT[i] - BT[i]))
done
echo -e "Process\tAT\tBT\tCT\tTAT\tWT"
for ((i=0; i<n; i++)); do
echo -e "$i\t${AT[i]}\t${BT[i]}\t${CT[i]}\t${TAT[i]}\t${WT[i]}"
done
}
echo "Choose Scheduling Algorithm:"
echo "1. FCFS"
echo "2. SJF (Non-Preemptive)"
echo "3. SRTF (Preemptive)"
echo "4. Round Robin (RR)"
echo "5. HRRN"
read choice
case $choice in
1) fcfs ;;
2) echo "SJF implementation coming soon!" ;;
3) echo "SRTF implementation coming soon!" ;;
4) echo "RR implementation coming soon!" ;;
5) echo "HRRN implementation coming soon!" ;;
*) echo "Invalid choice!" ;;
esac
