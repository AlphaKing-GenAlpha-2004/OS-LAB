echo "Enter the array limit"
read n
arr=()
echo "Enter the element to be searched"
read target
echo "Enter the elements:"
for((i=0;i<n;i++))
do
read num
arr+=($num)
done
found=0
for((i=0;i<n;i++))
do
number=${arr[i]}
if(($number==$target))
then
foundpos=$((i+1))
echo "Found in $foundpos"
found=1
break
fi
done
if((found==0))
then
echo "ELEMENT NOT PRESENT IN ARRAY"
fi

