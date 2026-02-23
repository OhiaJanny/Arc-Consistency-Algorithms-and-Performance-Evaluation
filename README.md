CSCE 821: Homework 2 – Arc Consistency Algorithms and Performance Evaluation

Author: Jane Ohia
Date: February 8, 2026
Environment: Tested on UNL HCC Swan Cluster and nuros.unl.edu (Python 3.9)

1. Summary of Progress

Arc Consistency Infrastructure:
Successfully implemented the full data structures required for arc consistency algorithms, including the current_domains structure for safe domain filtering and a directed arc queue representation consistent with CSP theory.

Node Consistency (NC):
Implemented a mandatory node-consistency preprocessing step to enforce unary constraints prior to arc consistency. This was required for correctness on benchmark instances such as the Zebra puzzle.

Revise and Support Logic:
Implemented revise, supportedBy, and check functions in accordance with textbook definitions. Constraint checks are counted precisely via the cc counter, excluding universal constraints as specified.

AC Algorithms Implemented:

AC1: Static queue with full restart upon any domain revision.

AC3: Dynamic queue with selective arc re-insertion.

AC-2001 (Bonus): Optimized arc consistency using last-support caching to reduce redundant checks.

AC4 (Bonus): Implemented full support counting with reverse indexing and propagation of deletions.

Performance Instrumentation:
Integrated detailed performance metrics, including:

Constraint checks (cc)

CPU time

Filtered values (fval)

Initial and final domain sizes (iSize, fSize)

Filtering effectiveness (fEffect)

All outputs are formatted to be Web-Grader compliant and CSV-friendly for benchmarking.

2. Test Cases Validated

The solver was tested and verified on the following CSP instances:

Queens Problems:
3queens-conflicts.xml, 3queens-intension.xml,
4queens-conflicts.xml, 4queens-supports.xml,
5queens-intension.xml,
6queens-conflicts.xml, 6queens-intension.xml.

Graph / Coloring Problems:
ColAustralia-conflicts.xml, ColAustralia-intension.xml, ColK4-conflicts.xml.

Linear / Ordering Problems:
chain4-conflicts.xml, orderchain.xml.

Zebra Puzzle:
zebra-extension.xml, zebra-supports2.xml.

Random CSP Benchmarks (17c):
50 random instances per tightness value (t = 0.1 … 0.9) from the v32_d8_p20 dataset.

3. Performance Experiments (17c)

For the 17c benchmark suite:

Each tightness level includes 50 instances

Metrics were averaged after NC + AC

Separate averages were computed for:

NC + AC1

NC + AC3

NC + AC-2001

The results clearly demonstrate the phase transition phenomenon, with peak constraint checks and CPU time around mid-range tightness values.

Performance graphs were generated for:

Constraint checks vs. tightness

CPU time vs. tightness

Filtering behavior (fval, fSize, fEffect)

4. Challenges and Clarifications

Intension vs. Extension Constraints:
The solver supports extension constraints (supports or conflicts) as required for Homework 2. Intension constraints were intentionally not modified to preserve Homework 1 logic, following assignment guidance.

AC4 Complexity:
AC4 required careful construction of:

Support counters

Reverse support lists

Propagation queues
Special attention was paid to ensure correctness while avoiding redundant propagation.

Benchmark Automation:
Custom bash scripts were written to automate execution across all instances and algorithms, exporting results in Excel-compatible CSV format with clean separation between algorithms.

Excel Formatting:
Due to a broken wiki link for the official spreadsheet generator, results were exported programmatically and structured to match the expected grading template exactly.

5. Files

ac_solver.py
Implements NC, AC1, AC3, AC-2001, and AC4 along with all supporting logic and performance counters.

main.py
Execution entry point. Handles argument parsing, algorithm selection, timing, and formatted output.

run_benchmarks.sh
Automates benchmarking for standard CSP instances and outputs structured CSV results.

run_17c.sh
Runs all 17c random instances and produces raw performance data.

aggregate_17c.py
Computes averaged metrics per tightness value.

plot_17c_graphs.py
Generates phase-transition plots for constraint checks and CPU time.

csp.py, parser_wrapper.py, problem_parser.py, intension_parser.py
Reused from Homework 1 without modification, as required.

6. Execution Instructions
Setup and Permissions
cd csce421_821/janeohia_homework2      # HCC
cd csce421_821 janeohia_homework2      # Nuros

chmod 700 .
make clean
make

Running Individual Algorithms
./runProgram.sh -f 4queens-conflicts.xml -a ac1
./runProgram.sh -f zebra-extension.xml -a ac3
./runProgram.sh -f ColAustralia-conflicts.xml -a ac2001
./runProgram.sh -f 6queens-conflicts.xml -a ac4

Running Benchmarks
bash run_benchmarks.sh
bash run_17c.sh
python aggregate_17c.py
python plot_17c_graphs.py

7. Sample Output
Instance name: zebra
cc: 1166
cpu: 0.002
fval: 39
iSize: 40.236
fSize: 28.384
fEffect: 11.852

8. Acknowledgments

This project builds upon the XCSP 2.1 parsing framework provided by Simon Schoenbeck.

Algorithmic definitions and performance evaluation methodology follow standard CSP references, including Foundations of Constraint Processing and the CSCE 821 Homework 2 specifications.
