import argparse
import time
import os
from parser_wrapper import load_csp_instance
from ac_solver import ACSolver

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("-f", required=True, help="Path to CSP instance xml")
    parser.add_argument("-a", required=True, choices=['ac1', 'ac3', 'ac2001', 'ac4'], 
                        help="AC algorithm to execute")
    args = parser.parse_args()

    # 1. Setup Phase: Load and Initialize
    t_setup_start = time.process_time()
    problem = load_csp_instance(args.f)
    solver = ACSolver(problem)
    solver.time_setup = time.process_time() - t_setup_start

    # 2. Working Phase: NC + AC Timing
    solver.start_time = time.process_time()
    
    # Enforce Node Consistency first (Mandatory for Zebra)
    nc_consistent = solver.enforce_nc()

    ac_consistent = False
    if nc_consistent:
        # Route to the selected algorithm
        if args.a == 'ac1':
            ac_consistent = solver.run_ac1()
        elif args.a == 'ac3':
            ac_consistent = solver.run_ac3()
        elif args.a == 'ac2001':
            ac_consistent = solver.run_ac2001()
        elif args.a == 'ac4':
            ac_consistent = solver.run_ac4()
    else:
        # If NC fails, problem is inconsistent; stop timer now
        solver.cpu_time = time.process_time() - solver.start_time
        ac_consistent = False

    # 3. Output Phase: Format for Web Grader
    instance_label = getattr(problem, 'name', os.path.basename(args.f))
    
    print(f"Instance name: {instance_label}")
    print(f"cc: {solver.cc}")
    print(f"cpu: {solver.cpu_time:.3f}")
    print(f"fval: {solver.fval}")
    print(f"iSize: {solver.i_size:.3f}")

    if ac_consistent:
        print(f"fSize: {solver.get_f_size():.3f}")
        print(f"fEffect: {solver.get_f_effect():.3f}")
    else:
        print(f"fSize: false")
        print(f"fEffect: false")

if __name__ == "__main__":
    main()
