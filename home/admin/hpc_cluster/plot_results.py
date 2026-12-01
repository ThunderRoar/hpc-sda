#!/usr/bin/env python3
"""
draw scaling figure

gets "final" runs from ~/hpc_cluster/results.csv
gets best Rmax for each node count and plots
"""
import csv
import os

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

RESULTS_FILE = os.path.expanduser("~/hpc_cluster/results.csv")

best_rmax = {}
with open(RESULTS_FILE) as f: 
    for row in csv.DictReader(f):
        if not row["run"].endswith("_final"):
            continue
        nodes = int(row["nodes"])
        rmax = float(row["rmax_gflops"])
        best_rmax[nodes] = max(best_rmax.get(nodes, 0.0), rmax)

node_counts = sorted(best_rmax)
measured = [best_rmax[n] for n in node_counts]
one_node = measured[0]


ideal = [one_node * n for n in node_counts]

efficiency = [100 * best_rmax[n] / (n * one_node) for n in node_counts]

fig, (left, right) = plt.subplots(1, 2, figsize=(10, 4))

left.plot(node_counts, measured, "o-", label="measured Rmax")
left.plot(node_counts, ideal, "--", label="ideal linear scaling")
left.set(xlabel="nodes", ylabel="GFLOPS", xticks=node_counts)
left.legend()

right.plot(node_counts, efficiency, "o-")
right.set(xlabel="nodes", ylabel="parallel efficiency (%)", xticks=node_counts, ylim=(0, 105))

fig.tight_layout()
fig.savefig("scaling.png", dpi=200)
print("wrote scaling.png")