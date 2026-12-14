#!/bin/bash
rm meatfile wham.dat result.dat

for i in `seq 0 36`
do
        begin=`echo| awk '{ print 23.504*10-'$i'*0.3*10}'`
        echo ''$i'.dat '$begin' 2.39' >> meatfile
done
wham 230.504 121.917 37 0.0001 300 0 meatfile wham.dat

awk '{printf "%s  %s\n", $1,$2}' wham.dat >result.dat

