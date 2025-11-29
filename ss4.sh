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
large=${arr[0]}
for num in ${arr[@]}
do
if((large<num))
then
large=$num
fi
done
echo "Largest element is $large"
