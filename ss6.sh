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
multi=1;
for num in ${arr[@]}
do
multi=$((multi*num))
done
echo "Multiplication of elements in array: $multi"

