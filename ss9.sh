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
odd=()
even=()
for num in ${arr[@]}
do
if((num%2==0))
then
even+=($num)
else
odd+=($num)
fi
done
echo "Even elements:"
for n1 in ${even[@]}
do
echo "$n1"
done
echo "Odd elements:"
for n2 in ${odd[@]}
do
echo "$n2"
done
