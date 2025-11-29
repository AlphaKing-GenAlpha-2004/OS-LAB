echo "Enter the array limit"
read n
arr=()
echo "Enter the elements:"
for((i=0;i<n;i++))
do
read num
arr+=($num)
done
echo "Array elements:"
for num in ${arr[@]}
do
echo "$num"
done
mid=$((n/2))
for((i=0;i<mid;i++))
do
temp=${arr[i]}
arr[i]=${arr[n-i-1]}
arr[n-i-1]=$temp
done
echo "Reversed Array:"
for num in ${arr[@]}
do
echo "$num"
done
