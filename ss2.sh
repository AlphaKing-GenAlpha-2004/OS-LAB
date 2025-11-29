echo "Enter the array limit"
read n
arr=()
sum=0;
echo "Enter the elements:"
for((i=0;i<n;i++))
do
read num
arr+=($num)
done
for num in ${arr[@]}
do
sum=$((sum+num))
done
echo "Sum of elements is $sum"
