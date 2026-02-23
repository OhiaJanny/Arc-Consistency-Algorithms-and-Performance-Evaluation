#!/bin/bash

# --------- CONFIG ---------
DATA_PATH="./17c/v32_d8_p20"
OUT="Graph_17c.csv"

# If your instance names are like: v32_d8_p20_t10_0.xcsp
# folder names like: v32_d8_p20_t10
# then this matches your current script pattern:
#   folder: v32_d8_p20_t${i}0
#   file:   v32_d8_p20_t${i}0_${j}.xcsp
# --------------------------

# Header row 1 (group titles)
echo ",NC+AC1 Average,,,,,, ,NC+AC3 Average,,,,,, ,NC+AC2001 Average,,,,,," > "$OUT"

# Header row 2 (column names)
echo "t,#CC,CPU,fval,iSize,fSize,fEffect,,#CC,CPU,fval,iSize,fSize,fEffect,,#CC,CPU,fval,iSize,fSize,fEffect" >> "$OUT"

# Helper: extract a metric from runProgram output
get_metric () {
  # $1 = full output string, $2 = label like "cc:" or "cpu:"
  echo "$1" | grep "^$2" | awk '{print $2}'
}

# Helper: extract fSize/fEffect lines that may be "false"
get_metric_allow_false () {
  echo "$1" | grep "^$2" | awk '{print $2}'
}

# Run per tightness
for i in $(seq 1 9); do
  t="0.$i"
  folder="v32_d8_p20_t${i}0"

  # Sums + count
  n=0

  ac1_cc_sum=0; ac1_cpu_sum=0; ac1_fval_sum=0; ac1_isize_sum=0; ac1_fsize_sum=0; ac1_feffect_sum=0
  ac3_cc_sum=0; ac3_cpu_sum=0; ac3_fval_sum=0; ac3_isize_sum=0; ac3_fsize_sum=0; ac3_feffect_sum=0
  a2k_cc_sum=0; a2k_cpu_sum=0; a2k_fval_sum=0; a2k_isize_sum=0; a2k_fsize_sum=0; a2k_feffect_sum=0

  for j in $(seq 0 49); do
    file="${DATA_PATH}/${folder}/v32_d8_p20_t${i}0_${j}.xcsp"

    # ---- AC1 ----
    out1=$(./runProgram.sh -f "$file" -a ac1)
    ac1_cc=$(get_metric "$out1" "cc:")
    ac1_cpu=$(get_metric "$out1" "cpu:")
    ac1_fval=$(get_metric "$out1" "fval:")
    ac1_isize=$(get_metric "$out1" "iSize:")
    ac1_fsize=$(get_metric_allow_false "$out1" "fSize:")
    ac1_feffect=$(get_metric_allow_false "$out1" "fEffect:")

    # ---- AC3 ----
    out3=$(./runProgram.sh -f "$file" -a ac3)
    ac3_cc=$(get_metric "$out3" "cc:")
    ac3_cpu=$(get_metric "$out3" "cpu:")
    ac3_fval=$(get_metric "$out3" "fval:")
    ac3_isize=$(get_metric "$out3" "iSize:")
    ac3_fsize=$(get_metric_allow_false "$out3" "fSize:")
    ac3_feffect=$(get_metric_allow_false "$out3" "fEffect:")

    # ---- AC2001 ----
    out2k=$(./runProgram.sh -f "$file" -a ac2001)
    a2k_cc=$(get_metric "$out2k" "cc:")
    a2k_cpu=$(get_metric "$out2k" "cpu:")
    a2k_fval=$(get_metric "$out2k" "fval:")
    a2k_isize=$(get_metric "$out2k" "iSize:")
    a2k_fsize=$(get_metric_allow_false "$out2k" "fSize:")
    a2k_feffect=$(get_metric_allow_false "$out2k" "fEffect:")

    # If fSize is "false", Excel will handle; BUT for averages we must skip non-numeric.
    # Your teammate’s sheet shows #DIV/0! when too many are false.
    # So: only average fSize/fEffect if numeric. Otherwise we just skip those for sums.

    # Count every instance
    n=$((n+1))

    # Numeric accumulators (use awk for float math)
    ac1_cc_sum=$(awk -v s="$ac1_cc_sum" -v x="$ac1_cc" 'BEGIN{print s+x}')
    ac1_cpu_sum=$(awk -v s="$ac1_cpu_sum" -v x="$ac1_cpu" 'BEGIN{print s+x}')
    ac1_fval_sum=$(awk -v s="$ac1_fval_sum" -v x="$ac1_fval" 'BEGIN{print s+x}')
    ac1_isize_sum=$(awk -v s="$ac1_isize_sum" -v x="$ac1_isize" 'BEGIN{print s+x}')
    if [[ "$ac1_fsize" != "false" ]]; then
      ac1_fsize_sum=$(awk -v s="$ac1_fsize_sum" -v x="$ac1_fsize" 'BEGIN{print s+x}')
    fi
    if [[ "$ac1_feffect" != "false" ]]; then
      ac1_feffect_sum=$(awk -v s="$ac1_feffect_sum" -v x="$ac1_feffect" 'BEGIN{print s+x}')
    fi

    ac3_cc_sum=$(awk -v s="$ac3_cc_sum" -v x="$ac3_cc" 'BEGIN{print s+x}')
    ac3_cpu_sum=$(awk -v s="$ac3_cpu_sum" -v x="$ac3_cpu" 'BEGIN{print s+x}')
    ac3_fval_sum=$(awk -v s="$ac3_fval_sum" -v x="$ac3_fval" 'BEGIN{print s+x}')
    ac3_isize_sum=$(awk -v s="$ac3_isize_sum" -v x="$ac3_isize" 'BEGIN{print s+x}')
    if [[ "$ac3_fsize" != "false" ]]; then
      ac3_fsize_sum=$(awk -v s="$ac3_fsize_sum" -v x="$ac3_fsize" 'BEGIN{print s+x}')
    fi
    if [[ "$ac3_feffect" != "false" ]]; then
      ac3_feffect_sum=$(awk -v s="$ac3_feffect_sum" -v x="$ac3_feffect" 'BEGIN{print s+x}')
    fi

    a2k_cc_sum=$(awk -v s="$a2k_cc_sum" -v x="$a2k_cc" 'BEGIN{print s+x}')
    a2k_cpu_sum=$(awk -v s="$a2k_cpu_sum" -v x="$a2k_cpu" 'BEGIN{print s+x}')
    a2k_fval_sum=$(awk -v s="$a2k_fval_sum" -v x="$a2k_fval" 'BEGIN{print s+x}')
    a2k_isize_sum=$(awk -v s="$a2k_isize_sum" -v x="$a2k_isize" 'BEGIN{print s+x}')
    if [[ "$a2k_fsize" != "false" ]]; then
      a2k_fsize_sum=$(awk -v s="$a2k_fsize_sum" -v x="$a2k_fsize" 'BEGIN{print s+x}')
    fi
    if [[ "$a2k_feffect" != "false" ]]; then
      a2k_feffect_sum=$(awk -v s="$a2k_feffect_sum" -v x="$a2k_feffect" 'BEGIN{print s+x}')
    fi
  done

  # Averages (keep 5-6 decimals like your teammate)
  ac1_cc_avg=$(awk -v s="$ac1_cc_sum" -v n="$n" 'BEGIN{printf "%.2f", s/n}')
  ac1_cpu_avg=$(awk -v s="$ac1_cpu_sum" -v n="$n" 'BEGIN{printf "%.6f", s/n}')
  ac1_fval_avg=$(awk -v s="$ac1_fval_sum" -v n="$n" 'BEGIN{printf "%.2f", s/n}')
  ac1_isize_avg=$(awk -v s="$ac1_isize_sum" -v n="$n" 'BEGIN{printf "%.2f", s/n}')

  ac3_cc_avg=$(awk -v s="$ac3_cc_sum" -v n="$n" 'BEGIN{printf "%.2f", s/n}')
  ac3_cpu_avg=$(awk -v s="$ac3_cpu_sum" -v n="$n" 'BEGIN{printf "%.6f", s/n}')
  ac3_fval_avg=$(awk -v s="$ac3_fval_sum" -v n="$n" 'BEGIN{printf "%.2f", s/n}')
  ac3_isize_avg=$(awk -v s="$ac3_isize_sum" -v n="$n" 'BEGIN{printf "%.2f", s/n}')

  a2k_cc_avg=$(awk -v s="$a2k_cc_sum" -v n="$n" 'BEGIN{printf "%.2f", s/n}')
  a2k_cpu_avg=$(awk -v s="$a2k_cpu_sum" -v n="$n" 'BEGIN{printf "%.6f", s/n}')
  a2k_fval_avg=$(awk -v s="$a2k_fval_sum" -v n="$n" 'BEGIN{printf "%.2f", s/n}')
  a2k_isize_avg=$(awk -v s="$a2k_isize_sum" -v n="$n" 'BEGIN{printf "%.2f", s/n}')

  # fSize/fEffect averages:
  # If too many were "false", teammate Excel shows #DIV/0!. We mimic that by leaving blank.
  # (Excel will compute its own #DIV/0! if you put formulas; for pure CSV, blank is best.)
  ac1_fsize_avg=$(awk -v s="$ac1_fsize_sum" -v n="$n" 'BEGIN{if(s==0)print ""; else printf "%.4f", s/n}')
  ac1_feffect_avg=$(awk -v s="$ac1_feffect_sum" -v n="$n" 'BEGIN{if(s==0)print ""; else printf "%.4f", s/n}')

  ac3_fsize_avg=$(awk -v s="$ac3_fsize_sum" -v n="$n" 'BEGIN{if(s==0)print ""; else printf "%.4f", s/n}')
  ac3_feffect_avg=$(awk -v s="$ac3_feffect_sum" -v n="$n" 'BEGIN{if(s==0)print ""; else printf "%.4f", s/n}')

  a2k_fsize_avg=$(awk -v s="$a2k_fsize_sum" -v n="$n" 'BEGIN{if(s==0)print ""; else printf "%.4f", s/n}')
  a2k_feffect_avg=$(awk -v s="$a2k_feffect_sum" -v n="$n" 'BEGIN{if(s==0)print ""; else printf "%.4f", s/n}')

  # OUTPUT ROW (blank separator columns after each group)
  echo "$t,\
$ac1_cc_avg,$ac1_cpu_avg,$ac1_fval_avg,$ac1_isize_avg,$ac1_fsize_avg,$ac1_feffect_avg,,\
$ac3_cc_avg,$ac3_cpu_avg,$ac3_fval_avg,$ac3_isize_avg,$ac3_fsize_avg,$ac3_feffect_avg,,\
$a2k_cc_avg,$a2k_cpu_avg,$a2k_fval_avg,$a2k_isize_avg,$a2k_fsize_avg,$a2k_feffect_avg" >> "$OUT"

done

echo "Done. Wrote: $OUT"
