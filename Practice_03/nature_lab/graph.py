import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
import sys
from pathlib import Path

if len(sys.argv) != 3:
    print('Usage: python3 graph.py PLANT_NAME GROWTH_RATE')
    sys.exit(1)

plant_name = sys.argv[1]
try:
    growth_rate = float(sys.argv[2])
except ValueError:
    print('Error: GROWTH_RATE must be a number')
    sys.exit(1)

days = [1, 2, 3, 4, 5]
heights = [day * growth_rate for day in days]

plt.figure(figsize=(7, 4))
plt.plot(days, heights, marker='o')
plt.title(f'Growth of {plant_name}')
plt.xlabel('Day')
plt.ylabel('Height (cm)')
plt.xticks(days)
plt.grid(True)

output_dir = Path(__file__).resolve().parent / 'output'
output_dir.mkdir(exist_ok=True)
filename = output_dir / f'{plant_name}.png'
plt.savefig(filename, bbox_inches='tight')
plt.close()
print(f'Graph saved: {filename}')