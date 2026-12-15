"""Recreate the Lab 7 ADC resolution figure with Matplotlib 3.6+."""

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from pathlib import Path
from math import log

r = 10000 * 2.375 / (4.55 - 2.375)
t = 1 / (1 / 298.15 + log(r / 10000) / 3435) - 273.15
gain = 181.7 + (t + 40) * (185.1 - 181.7) / 65  # mV/A below 25 C
mv = 4550 / 1024
delta = 5 / 68 * gain
print(f"R = {r:.2f} ohms, T = {t:.2f} C, S = {gain:.3f} mV/A")
print(f"{mv:.3f} mV/count; {delta:.3f} mV above offset = {delta/mv:.3f} counts")

fig, ax = plt.subplots(figsize=(9.4, 2.55), layout="constrained")
for index in range(5):
    ax.axvspan(index * mv, (index + 1) * mv,
               color="#edf3f7" if index % 2 == 0 else "#f9fafb")
    ax.text((index + 0.5) * mv, 0.22, f"Step {index + 1}", ha="center",
            va="center", fontsize=11, color="#3b5266")
ax.barh(0.53, delta, height=0.10, color="#165478")
ax.scatter(delta, 0.53, color="#a64722", s=92, edgecolor="white", zorder=3)
ax.text(delta, 0.74, f"{delta:.2f} mV  /  {delta / mv:.2f} steps",
        fontsize=12, weight="bold", color="#883a1c", ha="center")
ax.set_xticks([i * mv for i in range(6)], [f"{i * mv:.2f}" for i in range(6)])
ax.tick_params(axis="x", labelsize=11)
ax.set(xlim=(0, mv * 5), ylim=(0, 1.0), yticks=[])
ax.set_xlabel("Hall output above the zero-current offset (mV)", labelpad=8, fontsize=11)
ax.spines[["left", "right", "top"]].set_visible(False)
fig.savefig(Path(__file__).with_name("adc-resolution.png"), dpi=180, facecolor="white")
