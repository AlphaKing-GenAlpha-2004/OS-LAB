echo "Enter the array limit"
read n
arr=()
echo "Enter the elements:"
for((i=0;i<n;i++))
do
read num
arr+=($num)
done
secondlarge=${arr[0]}
large=${arr[0]}
for num in ${arr[@]}
do
if((large<num))
then
secondlarge=$large
large=$num
elif ((num>secondlarge && num!=large))
then
secondlarge=$num
fi
done
echo "Second largest element: $secondlarge"
 
