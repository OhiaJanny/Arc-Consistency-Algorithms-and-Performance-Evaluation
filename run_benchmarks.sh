#!/bin/bash

echo "Id,Name,\
AC1_CC,AC1_CPU,AC1_fval,AC1_iSize,AC1_fSize,AC1_fEffect,\
,\
AC3_CC,AC3_CPU,AC3_fval,AC3_iSize,AC3_fSize,AC3_fEffect,\
,\
AC2001_CC,AC2001_CPU,AC2001_fval,AC2001_iSize,AC2001_fSize,AC2001_fEffect,\
,\
AC4_CC,AC4_CPU,AC4_fval,AC4_iSize,AC4_fSize,AC4_fEffect" \
> benchmark.csv

id=1

for file in *.xml; do
  # ---------- AC1 ----------
  out1=$(./runProgram.sh -f "$file" -a ac1)
  name=$(echo "$out1" | grep "Instance name" | cut -d':' -f2 | xargs)

  ac1_cc=$(echo "$out1" | grep "cc:" | awk '{print $2}')
  ac1_cpu=$(echo "$out1" | grep "cpu:" | awk '{print $2}')
  ac1_fval=$(echo "$out1" | grep "fval:" | awk '{print $2}')
  ac1_isize=$(echo "$out1" | grep "iSize:" | awk '{print $2}')
  ac1_fsize=$(echo "$out1" | grep "fSize:" | awk '{print $2}')
  ac1_feffect=$(echo "$out1" | grep "fEffect:" | awk '{print $2}')

  # ---------- AC3 ----------
  out3=$(./runProgram.sh -f "$file" -a ac3)

  ac3_cc=$(echo "$out3" | grep "cc:" | awk '{print $2}')
  ac3_cpu=$(echo "$out3" | grep "cpu:" | awk '{print $2}')
  ac3_fval=$(echo "$out3" | grep "fval:" | awk '{print $2}')
  ac3_isize=$(echo "$out3" | grep "iSize:" | awk '{print $2}')
  ac3_fsize=$(echo "$out3" | grep "fSize:" | awk '{print $2}')
  ac3_feffect=$(echo "$out3" | grep "fEffect:" | awk '{print $2}')

  # ---------- AC2001 ----------
  out2001=$(./runProgram.sh -f "$file" -a ac2001)

  ac2001_cc=$(echo "$out2001" | grep "cc:" | awk '{print $2}')
  ac2001_cpu=$(echo "$out2001" | grep "cpu:" | awk '{print $2}')
  ac2001_fval=$(echo "$out2001" | grep "fval:" | awk '{print $2}')
  ac2001_isize=$(echo "$out2001" | grep "iSize:" | awk '{print $2}')
  ac2001_fsize=$(echo "$out2001" | grep "fSize:" | awk '{print $2}')
  ac2001_feffect=$(echo "$out2001" | grep "fEffect:" | awk '{print $2}')

  # ---------- AC4 ----------
  out4=$(./runProgram.sh -f "$file" -a ac4)

  ac4_cc=$(echo "$out4" | grep "cc:" | awk '{print $2}')
  ac4_cpu=$(echo "$out4" | grep "cpu:" | awk '{print $2}')
  ac4_fval=$(echo "$out4" | grep "fval:" | awk '{print $2}')
  ac4_isize=$(echo "$out4" | grep "iSize:" | awk '{print $2}')
  ac4_fsize=$(echo "$out4" | grep "fSize:" | awk '{print $2}')
  ac4_feffect=$(echo "$out4" | grep "fEffect:" | awk '{print $2}')

  echo "$id,$name,\
$ac1_cc,$ac1_cpu,$ac1_fval,$ac1_isize,$ac1_fsize,$ac1_feffect,\
,\
$ac3_cc,$ac3_cpu,$ac3_fval,$ac3_isize,$ac3_fsize,$ac3_feffect,\
,\
$ac2001_cc,$ac2001_cpu,$ac2001_fval,$ac2001_isize,$ac2001_fsize,$ac2001_feffect,\
,\
$ac4_cc,$ac4_cpu,$ac4_fval,$ac4_isize,$ac4_fsize,$ac4_feffect" \
>> benchmark.csv

  ((id++))
done
