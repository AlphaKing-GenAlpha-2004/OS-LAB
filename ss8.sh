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
for((i=0;i<n;i++))
do 
   for((j=0;j<n-i-1;j++))
   do
      if((arr[j+1]<arr[j]))
      then
      temp=${arr[j]}
      arr[j]=${arr[j+1]}
      arr[j+1]=$temp
      fi
   done
done
echo "Sorted Array:"
for num in ${arr[@]}
do
echo "$num"
done
