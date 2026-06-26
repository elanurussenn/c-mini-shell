echo
echo "*****************1.TEST***************"
pwd
ls
echo "HELLO WORLD OP.SYSTEM"
echo
echo "*****************2.TEST***************"
echo hello > a.txt
cat < a.txt | sort > sorted.txt
cat < sorted.txt
echo
echo "*****************3.TEST****************"
ls -l | grep hw1 | wc -l
echo
echo "*****************4.TEST***************"
sleep 5 &
echo
echo "*****************5.TEST***************"
ls olmayan 2> err.txt
echo "err.txt:"
cat err.txt
echo "****************************************"
echo
